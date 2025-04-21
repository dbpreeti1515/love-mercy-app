
// Flutter Core
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';

// State Management
import 'package:get/get.dart';

// Firebase
import 'package:cloud_firestore/cloud_firestore.dart';

// Navigation
import 'package:inloveandmercy/navbar.dart';
import 'package:no_screenshot/no_screenshot.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
// import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_prebuilt_video_conference/zego_uikit_prebuilt_video_conference.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../../utils/constant.dart';
import '../ImmamScreens/navBar/ImmamNavBar/NavBaar.dart';
import 'package:zego_uikit_prebuilt_video_conference/zego_uikit_prebuilt_video_conference.dart'
as conference;

// Utilities
import 'package:uuid/uuid.dart';

// ZEGOCLOUD SDKs

// Custom Controllers and Services
import '../MyScheduled/mySchedulecCallController.dart';
import '../notificationservice/notificationService.dart';
import '../session_Management/sessionManagement.dart';

class VideoConferencePage extends StatefulWidget {
  final String conferenceID;
  final String? userid;
  final String? username;
  final String? ScheduleById;
  final String? ScheduleByName;
  final List<String>? participantIDs; // Optional participant IDs

  const VideoConferencePage({
    Key? key,
    required this.conferenceID,
    this.userid,
    this.ScheduleById,
    this.ScheduleByName,
    this.username,
    this.participantIDs,
  }) : super(key: key);

  @override
  _VideoConferencePageState createState() => _VideoConferencePageState();
}

class _VideoConferencePageState extends State<VideoConferencePage> {
  late String effectiveUserID;
  late String effectiveUserName;
  String? userGender;
  String? userType;
  String? UserByid;
  final MyschedulecallController controller =
  Get.put(MyschedulecallController());
  final SessionManager sessionManager = SessionManager();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const MethodChannel platform =
  MethodChannel('com.inloveandmercy.screenshot');
  Timer? _timer; // For managing the timer
  DateTime? _callStartTime;
  Rx<Duration> callDuration = Duration.zero.obs; // Make call duration reactive
  final NoScreenshot _noScreenshot = NoScreenshot.instance;
  bool _isScreenshotProtectionEnabled = false;
  Map<String, DateTime> participantJoinTimes =
  {}; // Track participant join times
  StreamSubscription? participantSubscription;

  @override
  void initState() {
    super.initState();
    print("Schedule By ID in VideoConferencePage: ${widget.ScheduleById}");
    effectiveUserID = widget.userid ?? Uuid().v4();
    effectiveUserName = widget.username ?? "Guest";
    fetchUserData(); // Fetch user data during initialization
    _onCallStart();
    _enableScreenshotProtection();
    _listenToParticipantChanges();
  }

  void startCallTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      callDuration.value =
          callDuration.value + Duration(seconds: 1); // Update reactive variable
    });
  }

  void _listenToParticipantChanges() {
    participantSubscription = _firestore
        .collection('Calls')
        .doc(widget.conferenceID)
        .snapshots()
        .listen((snapshot) {
      if (snapshot.exists) {
        final data = snapshot.data();
        final participants = data?['participants'] as List<dynamic>? ?? [];
        print("Current participants: $participants");
        // Handle participant state here (e.g., update UI or logs)
      }
    });
  }

  Future<void> fetchUserData() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      final userTypeFromSession = session['userType'];
      print("Session userId: $userId, userType: $userType");
      if (userId != null && userTypeFromSession != null) {
        final userDoc = await _firestore
            .collection(
          userTypeFromSession == "Imam" ? 'imams' : 'users',
        )
            .doc(userId)
            .get();

        if (userDoc.exists) {
          final userData = userDoc.data()!;
          setState(() {
            effectiveUserName = userData['name'] ?? "Guest";
            userGender = userData['gender'] ?? "Unknown";
            userType = userTypeFromSession;
            UserByid = userId;
          });
        }
      }
    } catch (e) {
      print("Error fetching user data: $e");
    }
  }

  void _onCallStart() async {
    _callStartTime = DateTime.now();
    startCallTimer();
    _firestore.collection('Calls').doc(widget.conferenceID).set({
      'conferenceID': widget.conferenceID,
      'startTime': _callStartTime,
      'endTime': null,
      'status': 'In Progress',
      'initiator': {
        'userID': effectiveUserID,
        'userName': effectiveUserName,
      },
      'participants': [],
    }, SetOptions(merge: true));

    print("Call started at $_callStartTime");
  }

  void _onParticipantJoin(String participantID, String participantName) {
    final joinTime = DateTime.now();
    participantJoinTimes[participantID] = joinTime;

    _firestore.collection('Calls').doc(widget.conferenceID).update({
      'participants': FieldValue.arrayUnion([
        {
          'userID': participantID,
          'userName': participantName,
          'joinedAt': joinTime,
        }
      ]),
    });

    print("Participant joined: $participantName at $joinTime");
  }

  void _onParticipantLeave(String participantID, String participantName) async {
    final leaveTime = DateTime.now();
    final joinTime = participantJoinTimes[participantID] ?? leaveTime;
    final duration = leaveTime.difference(joinTime);

    DocumentReference callRef = _firestore.collection('Calls').doc(widget.conferenceID);

    try {
      // --- Update Calls Collection (Remove participant, Log Leave Time) ---
      await callRef.update({
        'participants': FieldValue.arrayRemove([participantID]), // ✅ Remove participant
        'participantsLog': FieldValue.arrayUnion([
          {
            'userID': participantID,
            'userName': participantName,
            'joinedAt': joinTime,
            'leftAt': leaveTime,
            'duration': duration.inSeconds,
          }
        ]),
      });

      print("✅ Updated Calls: Removed participant and logged leave time.");

      List<String> collections = ['ScheduledCalls', 'ImamCalls'];

      for (String collection in collections) {
        QuerySnapshot callSnapshot = await _firestore
            .collection(collection)
            .where('callerId', isEqualTo: widget.conferenceID)
            .get();

        if (callSnapshot.docs.isNotEmpty) {
          DocumentSnapshot callDoc = callSnapshot.docs.first;
          DocumentReference callRef = callDoc.reference;

          Map<String, dynamic> callData = callDoc.data() as Map<String, dynamic>;

          List<String> callParticipants = List<String>.from(callData['participants'] ?? []);

          // ✅ Remove participant
          callParticipants.remove(participantID);

          // Prepare update data
          Map<String, dynamic> updateData = {
            'participants': callParticipants,
          };

          // ✅ If no participants left, update status to "Completed"
          if (callParticipants.isEmpty) {
            updateData['status'] = 'Completed';
            updateData['endTime'] = leaveTime;
          }

          await callRef.update(updateData);
          print("✅ Updated $collection: Removed participant. Status updated if empty.");
        }
      }
    } catch (e) {
      print("❌ Error updating call data: $e");
    }
  }



  Future<void> _removeAllJoinedUsers(String callId) async {
    try {
      // Query Firestore to find the document with the matching callId
      QuerySnapshot querySnapshot = await _firestore
          .collection('ScheduledCalls')
          .where('callerId', isEqualTo: callId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        // Get the document ID
        String docId = querySnapshot.docs.first.id;

        // Update the document to clear the joinedUsers array
        await _firestore.collection('ScheduledCalls').doc(docId).update({
          'joinedUsers': [],
        });

        print("✅ All joined users removed from call $callId");
      } else {
        print("❌ No scheduled call found for the provided call ID.");
      }
    } catch (e) {
      print("❌ Error clearing joinedUsers in Firestore: $e");
    }
  }

  void _onCallEnd() async {
    await _disableScreenshotProtection(); // Disable screenshot protection

    _timer?.cancel();
    final callEndTime = DateTime.now();
    final totalCallDuration = callEndTime.difference(_callStartTime!);

    _firestore.collection('Calls').doc(widget.conferenceID).update({
      'endTime': callEndTime,
      'duration': totalCallDuration.inSeconds, // Duration in seconds
      'status': 'Completed',
    });

    print("Call ended at $callEndTime, total duration: $totalCallDuration");
  }

  Future<void> onMeetingEnd(String callerId) async {
    try {
      final leaveTime = DateTime.now();

      // 🔹 Check and update ScheduledCalls & ImamCalls
      List<String> collections = ['ScheduledCalls', 'ImamCalls'];
      String? callCollection;

      for (String collection in collections) {
        QuerySnapshot querySnapshot = await _firestore
            .collection(collection)
            .where('callerId', isEqualTo: callerId)
            .get();

        if (querySnapshot.docs.isNotEmpty) {
          callCollection = collection;
          DocumentSnapshot doc = querySnapshot.docs.first;
          DocumentReference callRef = doc.reference;
          Map<String, dynamic> callData = doc.data() as Map<String, dynamic>;

          List<String> callParticipants = List<String>.from(callData['participants'] ?? []);

          // 🔹 Remove caller from participants list
          callParticipants.remove(callerId);

          // 🔹 Prepare update data
          Map<String, dynamic> updateData = {
            'participants': callParticipants,
          };

          // 🔹 If no participants remain, mark the meeting as "Completed"
          if (callParticipants.isEmpty) {
            updateData['status'] = 'Completed';
            updateData['endTime'] = leaveTime;
          }

          await callRef.update(updateData);
          print("✅ Updated $collection: Meeting status updated.");
        } else {
          print("❌ No document found for callerId: $callerId in $collection.");
        }
      }

      // 🔹 Notify user
      Get.snackbar(
        "Meeting Ended",
        "The meeting has been successfully ended.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // 🔹 Redirect based on user type
      print("User Gender = $userGender, User Type = $userType");

      // 🔹 Redirect based on user type
      print("User Gender = $userGender, User Type = $userType, Call Collection = $callCollection");

      if (userGender == 'Male' && userType == 'User') {
        if (callCollection == 'ImamCalls') {
          // If the call is from 'ImamCalls', redirect male users to CustomNavigationBar
          Get.offAll(() => CustomNavigationBar());
        } else {
          // If the call is not from 'ImamCalls', show the request again popup
          _showRequestAgainPopup(effectiveUserName, UserByid);
        }
      } else if (userType == "Imam") {
        Get.offAll(() => ImmamNavigationBar());
      } else if (userType == "User" && userGender == 'Female') {
        Get.offAll(() => CustomNavigationBar());
      } else {
        Get.back();
      }

    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to end the meeting.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      print("❌ Error ending meeting: $e");
    }
  }


  Future<void> _showRequestAgainPopup(username, userID) async {
    await Future.delayed(
        Duration(milliseconds: 100)); // Delay to ensure UI thread is free
    Get.defaultDialog(
      title: "Request Another Call",
      middleText:
      "Would you like to request another call? You can connect with the user again.",
      confirm: ElevatedButton(
        onPressed: () {
          if (widget.ScheduleById != null && widget.ScheduleById!.isNotEmpty) {
            sendNotificationToScheduledById(widget.ScheduleById!, username,
                userID, widget.ScheduleByName.toString(),"Revise Call Request 📞","Asalaamu alaikum, $username has requested another call with you.");
          } else {
            Get.snackbar(
                "Error", "Schedule By ID is missing. Cannot send request.",
                backgroundColor: Colors.red, colorText: Colors.white);
          }
          Get.offAll(CustomNavigationBar(
            initialIndex: 0,
          ));
        },
        child: const Text("Yes"),
      ),
      cancel: TextButton(
        onPressed: () {
          if (widget.ScheduleById != null && widget.ScheduleById!.isNotEmpty) {
            sendNotificationToScheduledById(widget.ScheduleById!, username,
                userID, widget.ScheduleByName.toString(),"Revise Call Request 📞","Asalaamu alaikum, $username is no longer interested in the call");
          } else {
            Get.snackbar(
                "Error", "Schedule By ID is missing. Cannot send request.",
                backgroundColor: Colors.red, colorText: Colors.white);
          }
          Get.off(CustomNavigationBar());
        },
        child: const Text("No"),
      ),
    );
  }

  List<ZegoUIKitUser> _buildInvitees() {
    if (widget.participantIDs == null || widget.participantIDs!.isEmpty) {
      return [];
    }

    return widget.participantIDs!
        .map((id) => ZegoUIKitUser(id: id, name: "Participant $id"))
        .toList();
  }

  @override
  void dispose() {
    participantSubscription?.cancel();
    _onCallEnd();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final invitees = _buildInvitees();

    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("Video Conference"),
      // ),
      body: SafeArea(
        child: Stack(
          children: [
            ZegoUIKitPrebuiltVideoConference(
              appID: yourAppID,
              appSign: yourAppSign,
              userID: effectiveUserID,
              userName: effectiveUserName,
              conferenceID: widget.conferenceID,
              config: ZegoUIKitPrebuiltVideoConferenceConfig(
                duration: ZegoVideoConferenceDurationConfig(isVisible: true),
                background: Container(
                  color: Colors.black54,
                ),
                leaveConfirmDialogInfo: ZegoLeaveConfirmDialogInfo(
                  title: "Leave the conference",
                  message:
                  "Are you sure to leave the conference the meeting will be remove after left the meet?",
                  cancelButtonName: "Cancel",
                  confirmButtonName: "Confirm",
                ),
                audioVideoViewConfig:
                conference.ZegoPrebuiltAudioVideoViewConfig(
                  useVideoViewAspectFill:
                  true, // Ensures the video fills the container

                  backgroundBuilder: (context, size, user, extraInfo) {
                    return Container(color: Colors.black54);
                  },
                ),
                onLeave: () async {
                  await onMeetingEnd(widget.conferenceID);
                  _onCallEnd();
                  _onParticipantLeave(effectiveUserID, effectiveUserName);
                  // await FirebaseFirestore.instance
                  //     .collection('ScheduledCalls')
                  //     .where('callerId', isEqualTo: widget.conferenceID)
                  //     .get()
                  //     .then((snapshot) {
                  //   if (snapshot.docs.isNotEmpty) {
                  //     snapshot.docs.first.reference.update({
                  //       'status': 'Call Complete',
                  //       'CompleteAt': Timestamp.now(),
                  //     });
                  //   }
                  // });
                  // await FirebaseFirestore.instance
                  //     .collection('ImamCalls')
                  //     .where('callerId', isEqualTo: widget.conferenceID)
                  //     .get()
                  //     .then((snapshot) {
                  //   if (snapshot.docs.isNotEmpty) {
                  //     snapshot.docs.first.reference.update({
                  //       'status': 'Call Complete',
                  //       'CompleteAt': Timestamp.now(),
                  //     });
                  //   }
                  // });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> sendNotificationToScheduledById(String scheduledById,
      String username, String byUser, String scheduleBy,String tittle,String Description) async {
    try {
      // Save notification to Firestore
      await FirebaseFirestore.instance.collection('Notifications').add({
        'byUserId': byUser,
        'requestSentby': username,
        'toUserId': scheduledById,
        'RequestSentToUsername': scheduleBy,
        'message':
        "Asalaamu alaikum, $username has requested another call with you.",
        'timestamp': Timestamp.now(),
        'status': 'waiting', // You can use 'unread' or 'new' for tracking
      });

      print("Notification saved to Firestore successfully.");

      // Retrieve the recipient's device token
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(scheduledById)
          .get();

      String? deviceToken = userDoc['onesignal_player_id'];

      // ✅ Send push notification if device token is available
      if (deviceToken != null && deviceToken.isNotEmpty) {
        await NotificationService().sendOneSignalNotification(
          deviceToken,

          Description, tittle,"callSchedule"
        );
        print("Push notification sent successfully.");
      } else {
        print(
            "No device token found for user: $scheduledById. Push notification skipped.");
      }

      Get.snackbar(
        "Request Sent",
        "Your request for another call has been sent.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      print("Error sending notification: $e");
      // Get.snackbar(
      //   "Error",
      //   "Failed to send the request.",
      //   backgroundColor: Colors.red,
      //   colorText: Colors.white,
      // );
    }
  }

  Future<void> _enableScreenshotProtection() async {
    try {
      bool result = await _noScreenshot.screenshotOff();
      setState(() {
        _isScreenshotProtectionEnabled = result;
      });
      debugPrint('Screenshot protection enabled: $result');
    } catch (e) {
      debugPrint('Failed to enable screenshot protection: $e');
    }
  }

  Future<void> _disableScreenshotProtection() async {
    try {
      bool result = await _noScreenshot.screenshotOn();
      setState(() {
        _isScreenshotProtectionEnabled = !result;
      });
      debugPrint('Screenshot protection disabled: $result');
    } catch (e) {
      debugPrint('Failed to disable screenshot protection: $e');
    }
  }
}
