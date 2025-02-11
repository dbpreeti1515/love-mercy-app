import 'package:audioplayers/audioplayers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/MyScheduled/myScheduleCallScreen.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

import '../femaleVideoCall/videocall.dart';
import '../session_Management/sessionManagement.dart';

class MyschedulecallController extends GetxController {
  // Observable list to store scheduled calls
  static MyschedulecallController get instance=> Get.find();
  var scheduledCalls = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs; // Loading indicator
  var loggedInUserName = ''.obs; // Store logged-in user name
  var loggedInUserGender = ''.obs; // Store logged-in user gender
  var loggedInUserid = ''.obs; // Store logged-in user ID
  final sessionManager = SessionManager();


  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    fetchUserData();
    listenToScheduledCalls();
    listenToImamCalls();
    listenForMeetingDeletions();
  }

  // Fetch user data from Firebase
  Future<void> fetchUserData() async {
    try {
      isLoading.value = true;
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      final userType = session['userType'];

      loggedInUserid.value = userId ?? '';

      if (userId != null && userType != null) {
        final collection = userType.toLowerCase() == 'imam' ? 'imams' : 'users';
        final userDoc =
            await _firestore.collection(collection).doc(userId).get();

        if (userDoc.exists) {
          final userData = userDoc.data()!;
          loggedInUserName.value = userData['name'] ?? 'Unknown';
          loggedInUserGender.value = userData['gender'] ?? 'Unknown';
        } else {
          print("User document not found in collection: $collection");
        }
      } else {
        print("User ID or User Type is missing from the session.");
      }
    } catch (e) {
      print("Error fetching user data: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Listen to real-time updates for both Scheduled and Imam Calls
  void listenToScheduledCalls() {
    _listenToCalls('ScheduledCalls');
  }

  void listenToImamCalls() {
    _listenToCalls('ImamCalls');
  }

  void _listenToCalls(String collectionName) {
    isLoading.value = true;
    try {
      sessionManager.getUserSession().then((session) {
        final userId = session['userId'];

        if (userId != null) {
          // Create streams for each query
          final streams = [
            _firestore
                .collection(collectionName)
                .where('scheduledById', isEqualTo: userId)
                .snapshots(),
            _firestore
                .collection(collectionName)
                .where('requestedById', isEqualTo: userId)
                .snapshots(),
            _firestore
                .collection(collectionName)
                .where('ImamID', isEqualTo: userId)
                .snapshots(),
          ];

          // Listen to each stream and process the results
          for (var stream in streams) {
            stream.listen((snapshot) {
              final calls = snapshot.docs.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                data['id'] = doc.id;
                data['collection'] = collectionName;
                data['sourceCollection'] =
                    collectionName; // Add source collection
                return data;
              }).toList();

              // Update the scheduledCalls list with deduplicated data
              _updateScheduledCalls(calls);
            });
          }
        }
      });
    } catch (e) {
      print("Error listening to $collectionName: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void _updateScheduledCalls(List<Map<String, dynamic>> newCalls) {
    final Map<String, Map<String, dynamic>> uniqueCalls = {};

    // Add existing calls to the map
    for (var call in scheduledCalls) {
      uniqueCalls[call['callerId']] = call;
    }

    // Add or update calls with new data
    for (var call in newCalls) {
      uniqueCalls[call['callerId']] = call;
    }

    // Update the observable list with deduplicated calls
    scheduledCalls.assignAll(uniqueCalls.values.toList());
  }

  // Cancel and delete a call for both Scheduled and Imam Calls
  Future<void> cancelAndDeleteScheduledCall(String callerId) async {
    isLoading.value = true;
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null || userId.isEmpty) {
        Get.snackbar("Error", "User ID is missing. Cannot cancel the call.");
        return;
      }

      // Cancel and delete from ScheduledCalls
      await _cancelAndDeleteCallFromCollection(
          'ScheduledCalls', callerId, userId);

      // Cancel and delete from ImamCalls
      await _cancelAndDeleteCallFromCollection('ImamCalls', callerId, userId);

      Get.snackbar(
        "Success",
        "Call canceled and removed successfully.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to cancel and delete the call: $e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _cancelAndDeleteCallFromCollection(
      String collectionName, String callerId, String userId) async {
    final querySnapshot = await _firestore
        .collection(collectionName)
        .where('callerId', isEqualTo: callerId)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      final callDoc = querySnapshot.docs.first;
      final callData = callDoc.data();

      // Move the call to CanceledCalls collection
      await _firestore
          .collection('CanceledCalls')
          .doc(callData['callerId'])
          .set({
        ...callData,
        'canceledById': userId,
        'canceledAt': Timestamp.now(),
      });

      // Delete the original call document
      await callDoc.reference.delete();

      // Remove the call from the observable list
      scheduledCalls.removeWhere((call) => call['callerId'] == callerId);
    }
  }

  // Listen for meeting deletions
  void listenForMeetingDeletions() {
    _listenForDeletions('ScheduledCalls');
    _listenForDeletions('ImamCalls');
  }

  void _listenForDeletions(String collectionName) {
    _firestore.collection(collectionName).snapshots().listen((snapshot) {
      for (var change in snapshot.docChanges) {
        if (change.type == DocumentChangeType.removed) {
          final callerId = change.doc['callerId'];
          scheduledCalls.removeWhere((call) => call['callerId'] == callerId);
          print("Meeting with ID $callerId removed from $collectionName.");
        }
      }
    });
  }

  void listenForCallStatus(String callId) {
    _firestore
        .collection('ScheduledCalls')
        .where('callerId', isEqualTo: callId)
        .snapshots()
        .listen((snapshot) {
      _handleCallStatus(snapshot, callId);
    });

    _firestore
        .collection('ImamCalls')
        .where('callerId', isEqualTo: callId)
        .snapshots()
        .listen((snapshot) {
      _handleCallStatus(snapshot, callId);
    });
  }

  void _handleCallStatus(QuerySnapshot snapshot, String callId) {
    if (snapshot.docs.isNotEmpty) {
      final data = snapshot.docs.first.data() as Map<String, dynamic>;
      final status = data['status'];
      final startedById = data['startedById'] ?? '';
      final startedByName = data['startedByName'] ?? '';
      final joinedUsers = List<String>.from(data['joinedUsers'] ?? []);

      print('Listener triggered for callId: $callId, status: $status');

      // if (loggedInUserGender.value.toLowerCase() == 'female') {
      //   print("Incoming call popup not shown as the user is female.");
      //   return;
      // }
      // Skip showing the popup if the current user started the call
      // Skip if the user is already in the joinedUsers list
      if (joinedUsers.contains(loggedInUserid.value)) {
        print(
            "Incoming call popup not shown because the user already joined the call.");
        return;
      }
      if (loggedInUserid.value == startedById) {
        print(
            "Incoming call popup not shown because the user started the call.");
        return;
      }

      if (status == 'in-progress') {
        _showIncomingCallPopup(
          callId: callId,
          initiatorName: data['startedByName'] ?? 'Unknown',
          ScheduleById: data['scheduledById'] ?? "Unknown",
          ScheduleByName: data['scheduledByName'] ?? "Unknown",
          userId: loggedInUserid.value,
          userName: loggedInUserName.value,
        );
      }
    }
  }

  // Show incoming call popup
  void _showIncomingCallPopup({
    required String callId,
    required String initiatorName,
    required String ScheduleById,
    required String ScheduleByName,
    required String? userId,
    required String? userName,
  }) {
    Get.to(() => IncomingCallScreen(
      callId: callId,
      initiatorName: initiatorName,
      ScheduleById: ScheduleById,
      scheduleByName: ScheduleByName,
      userId: userId,
      userName: userName,
    ));
  }
}

class IncomingCallScreen extends StatelessWidget {
  final String callId;
  final String initiatorName;
  final String ScheduleById;
  final String scheduleByName;
  final String? userId;
  final String? userName;

  IncomingCallScreen({
    required this.callId,
    required this.initiatorName,
    required this.ScheduleById,
    required this.scheduleByName,
    this.userId,
    this.userName,
  });
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    final audioPlayer = AudioPlayer();

    // Play the ringtone
    audioPlayer.play(
        AssetSource('audio/call.mp3')); // Add your ringtone file in assets

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Top: Status Bar and User Info
          Positioned(
            top: MediaQuery.of(context).size.height * 0.2,
            left: 0,
            right: 0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Caller Avatar
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.grey[800],
                  child: Icon(
                    Icons.person,
                    size: 60,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
                // Caller Name
                Text(
                  initiatorName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                // Call Prompt
                Text(
                  "Incoming Call...",
                  style: TextStyle(
                    color: Colors.grey[300],
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          // Bottom: Accept and Reject Buttons
          Positioned(
            bottom: MediaQuery.of(context).size.height * 0.15,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Reject Button
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        audioPlayer.stop(); // Stop the ringtone
                        Get.back(); // Dismiss the screen
                      },
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.red,
                        child: Icon(
                          Icons.call_end,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Reject",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),

                // Accept Button
                Column(
                  children: [
                    GestureDetector(
                      onTap: () async {
                        bool hasPermissions =
                            await _checkAndRequestPermissions(context);

                        if (hasPermissions) {
                          try {
                            audioPlayer.stop(); // Stop the ringtone
                            // Get.back(); // Dismiss the screen

                            // Query Firestore to find the document with the matching callId
                            QuerySnapshot querySnapshot = await _firestore
                                .collection('ScheduledCalls')
                                .where('callerId', isEqualTo: callId)
                                .get();

                            if (querySnapshot.docs.isNotEmpty) {
                              // Get the document ID
                              String docId = querySnapshot.docs.first.id;

                              // Update the 'joinedUsers' field
                              await _firestore
                                  .collection('ScheduledCalls')
                                  .doc(docId)
                                  .update({
                                'joinedUsers': FieldValue.arrayUnion([userId]),
                              });

                              // Navigate to the video conference screen
                              Get.offAll(() => VideoConferencePage(
                                    conferenceID: callId,
                                    userid: userId,
                                    username: userName ?? "Guest",
                                    ScheduleById: ScheduleById,
                                    ScheduleByName: scheduleByName,
                                  ));
                            } else {
                              // Handle case where no document is found
                              Get.snackbar(
                                "Error",
                                "No scheduled call found for the provided call ID.",
                                backgroundColor: Colors.red,
                                colorText: Colors.white,
                              );
                            }
                          } catch (e) {
                            print("Error updating Firestore document: $e");
                            Get.snackbar(
                              "Error",
                              "Unable to join the call. Please try again.",
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                          }
                        } else {
                          Get.snackbar(
                            "Permissions Required",
                            "Please grant the required permissions to proceed with the call.",
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                          );
                        }
                      },
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.green,
                        child: Icon(
                          Icons.call,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Accept",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Future<bool> _checkAndRequestPermissions(BuildContext context) async {
  // Check the status of each permission
  PermissionStatus cameraStatus = await Permission.camera.status;
  PermissionStatus microphoneStatus = await Permission.microphone.status;

  List<String> deniedPermissions = [];

  if (!cameraStatus.isGranted) deniedPermissions.add('Camera');
  if (!microphoneStatus.isGranted) deniedPermissions.add('Microphone');

  if (deniedPermissions.isEmpty) {
    // All permissions are granted
    return true;
  }

  // Show popup for denied permissions
  bool shouldRequest = await _showPermissionPopup(context, deniedPermissions);

  if (shouldRequest) {
    // Request the necessary permissions
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
      Permission.microphone,
    ].request();

    return statuses[Permission.camera]?.isGranted == true &&
        statuses[Permission.microphone]?.isGranted == true;
  }

  return false;
}

Future<bool> _showPermissionPopup(
    BuildContext context, List<String> deniedPermissions) async {
  return await showDialog<bool>(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Permissions Required'),
            content: Text(
                'This app needs access to ${deniedPermissions.join(', ')} to continue.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(true);
                },
                child: const Text('Grant Permissions'),
              ),
            ],
          );
        },
      ) ??
      false;
}
