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

  Duration _callDuration = Duration.zero; // To store the call duration
  @override
  void initState() {
    super.initState();
    print("Schedule By ID in VideoConferencePage: ${widget.ScheduleById}");
    effectiveUserID = widget.userid ?? Uuid().v4();
    effectiveUserName = widget.username ?? "Guest";
    fetchUserData(); // Fetch user data during initialization
    // enableScreenshotRestriction();
    // ScreenshotRestriction.disableScreenshotRestriction(); // Call the method to disable screenshots


    _onCallStart();
    _enableScreenshotProtection();
    _listenToParticipantChanges();
    // initZegoSDK();
  }


  void startCallTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      callDuration.value =
          callDuration.value + Duration(seconds: 1); // Update reactive variable
    });
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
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

  void _onCallStart() async{
    // await _enableScreenshotProtection(); // Enable screenshot protection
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

  void _onParticipantLeave(String participantID, String participantName) {
    final leaveTime = DateTime.now();
    final joinTime = participantJoinTimes[participantID] ?? leaveTime;
    final duration = leaveTime.difference(joinTime);

    _firestore.collection('Calls').doc(widget.conferenceID).update({
      'participants': FieldValue.arrayUnion([
        {
          'userID': participantID,
          'userName': participantName,
          'joinedAt': joinTime,
          'leftAt': leaveTime,
          'duration': duration.inSeconds,
        }
      ]),
    });

    print(
        "Participant left: $participantName at $leaveTime after $duration seconds");
  }

  void _onCallEnd() async{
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

  // Future<void> enableScreenshotRestriction() async {
  //   try {
  //     await platform.invokeMethod('enableScreenshotRestriction');
  //     print("Screenshot restriction enabled.");
  //   } on PlatformException catch (e) {
  //     print("Failed to enable screenshot restriction: ${e.message}");
  //   }
  // }

  // Future<void> disableScreenshotRestriction() async {
  //   try {
  //     await platform.invokeMethod('disableScreenshotRestriction');
  //     print("Screenshot restriction disabled.");
  //   } on PlatformException catch (e) {
  //     print("Failed to disable screenshot restriction: ${e.message}");
  //   }
  // }

  Future<void> onMeetingEnd(String callerId) async {
    try {
      final querySnapshot = await _firestore
          .collection('ScheduledCalls')
          .where('callerId', isEqualTo: callerId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final doc = querySnapshot.docs.first;

        //Schedule call cut
        await doc.reference.delete();

        Get.snackbar(
            "Meeting Ended", "The meeting has been successfully ended.",
            backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        print("No document found for callerId: $callerId");
      }

      // Display the popup based on gender and user type
      print("User Gender = $userGender, User Type = $userType");
      if (userGender == 'Male' && userType == 'User') {
        _showRequestAgainPopup(effectiveUserName, UserByid);

      }
      if (userType == "Imam") {
        Get.off(ImmamNavigationBar());
      }
      if (userType == "User" && userGender == 'Female') {
        Get.off(CustomNavigationBar());
        // await doc.reference.delete();
      } else {
        Get.back();
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to end the meeting.",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> _showRequestAgainPopup(username, userID) async {
    await Future.delayed(Duration(milliseconds: 100)); // Delay to ensure UI thread is free
    Get.defaultDialog(
      title: "Request Another Call",
      middleText: "Would you like to request another call? You can connect with the user again.",
      confirm: ElevatedButton(
        onPressed: () {
          if (widget.ScheduleById != null && widget.ScheduleById!.isNotEmpty) {
            sendNotificationToScheduledById(widget.ScheduleById!, username, userID, widget.ScheduleByName);
          } else {
            Get.snackbar("Error", "Schedule By ID is missing. Cannot send request.",
                backgroundColor: Colors.red, colorText: Colors.white);
          }
          Get.offAll(CustomNavigationBar(initialIndex: 0,));
        },
        child: const Text("Yes"),
      ),
      cancel: TextButton(
        onPressed: () {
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
              appID: yourAppID ,
              appSign: yourAppSign ,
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
                  foregroundBuilder: (context, size, user, extraInfo) {
                    return Text(
                      user?.name ?? "Unknown",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    );
                  },
                  backgroundBuilder: (context, size, user, extraInfo) {
                    return Container(color: Colors.black54);
                  },
                ),
                onLeave: () async {
                  // await disableScreenshotRestriction();
                  // await ScreenshotRestriction.enableScreenshotRestriction(); // Call the method to disable screenshots

                  await onMeetingEnd(widget.conferenceID);
                  _onCallEnd();
                  _onParticipantLeave(effectiveUserID, effectiveUserName);
                  await FirebaseFirestore.instance
                      .collection('ScheduledCalls')
                      .where('callerId', isEqualTo: widget.conferenceID)
                      .get()
                      .then((snapshot) {
                    if (snapshot.docs.isNotEmpty) {
                      snapshot.docs.first.reference.update({
                        'status': 'Call Complete',
                        'CompleteAt': Timestamp.now(),
                      });
                    }
                  });
                  await FirebaseFirestore.instance
                      .collection('ImamCalls')
                      .where('callerId', isEqualTo: widget.conferenceID)
                      .get()
                      .then((snapshot) {
                    if (snapshot.docs.isNotEmpty) {
                      snapshot.docs.first.reference.update({
                        'status': 'Call Complete',
                        'CompleteAt': Timestamp.now(),
                      });
                    }
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> sendNotificationToScheduledById(
      String scheduledById, username, byUser, Scheduleby) async {
    try {
      await FirebaseFirestore.instance.collection('Notifications').add({
        'byUserId': byUser,
        'requestSentby': username,
        'toUserId': scheduledById,
        'RequestSentToUsername ': Scheduleby,
        'message':
            "Asalaamu alaikum, $username has requested another call with you.",
        'timestamp': Timestamp.now(),
        'status': 'waiting', // You can use 'unread' or 'new' for tracking
      });
      Get.snackbar(
          "Request Sent", "Your request for another call has been sent.",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      Get.snackbar("Error", "Failed to send the request.",
          backgroundColor: Colors.red, colorText: Colors.white);
      print("Error sending notification: $e");
    }
  }

  void _onAllUsersLeft() {
    print("All users have left the conference. Ending the call.");
    // Add your logic here when the call ends, e.g., notify the admin
    Get.snackbar(
      "Call Ended",
      "All participants have left the conference.",
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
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

// class ScreenshotRestriction {
//   static const MethodChannel _channel = MethodChannel('com.inloveandmercy.screenshot');
//
//   static Future<void> disableScreenshotRestriction() async {
//     try {
//       await _channel.invokeMethod('disableScreenshotRestriction');
//     } catch (e) {
//       print('Error disabling screenshot restriction: $e');
//     }
//   }
//
//   static Future<void> enableScreenshotRestriction() async {
//     try {
//       await _channel.invokeMethod('enableScreenshotRestriction');
//     } catch (e) {
//       print('Error enabling screenshot restriction: $e');
//     }
//   }
// }
