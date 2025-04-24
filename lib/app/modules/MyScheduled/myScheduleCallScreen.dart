import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/femaleVideoCall/videocall.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/app/utils/constant.dart';
import 'package:intl/intl.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../notificationservice/notificationService.dart';
import 'mySchedulecCallController.dart';

class MyScheduleCallScreen extends GetView<MyschedulecallController> {
  final MyschedulecallController controller = Get.put(MyschedulecallController());
  String _formatDate(String originalDate) {
    try {
      final parsedDate = DateTime.parse(originalDate);
      // List of month names
      const monthNames = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec'
      ];

      String monthName = monthNames[parsedDate.month - 1];
      return "$monthName ${parsedDate.day}, ${parsedDate.year}";
    } catch (e) {
      print("Error parsing date: $e");
      return originalDate; // Return the original date if parsing fails
    }
  }
  Future<void> initializeCallInvitationService(
      String userID, String userName) async {
    ZegoUIKitPrebuiltCallInvitationService().init(
      appID: yourAppID,
      appSign:
      yourAppSign,
      userID: userID,
      userName: userName,
      plugins: [ZegoUIKitSignalingPlugin()],
    );

    print('Zego Call Invitation Service initialized for user: $userName');
  }
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    // controller.fetchScheduledCalls();
    // controller.fetchUserData();

    return Scaffold(
      appBar: AppBar(centerTitle: false,
        title: Text('Scheduled Matrimony Calls', style: AppTextstyle.whitemid),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        backgroundColor: kPrimaryColor,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Obx(() {
            if (controller.isLoading.value) {
              return Center(child: CircularProgressIndicator()); // Show loading indicator
            }
            if (controller.scheduledCalls.isEmpty) {
              return Center(child: Text('No scheduled calls available.'));
            }


                return
                  ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.scheduledCalls.length,
                    itemBuilder: (context, index) {
                      var call = controller.scheduledCalls[index];
                      String requestedByName = call['requestedByName'] as String? ?? 'Unknown';
                      String formattedDate = _formatDate(call['date'] as String? ?? 'Unknown');
                      String ScheduleById = call['scheduledById'] as String? ?? 'Unknown';
                      String initial = requestedByName.isNotEmpty ? requestedByName[0] : 'N/A';
                      int selectedDuration = int.tryParse(call['duration'].toString()) ?? 0;
                      print(selectedDuration);

                      String sourceCollection = call['sourceCollection'] ?? ''; // Retrieve the source collection
// Check if the source is "Imam Calls"
                      bool isImamCall = sourceCollection == 'ImamCalls';

                      controller.listenForCallStatus(call['callerId']);
                      print('Listening for callerId: ${call['callerId']}');
                      final isMale = controller.loggedInUserGender.value.toLowerCase() == 'male';
                      // Parse the date and time correctly

                      DateTime scheduledDate = DateTime.parse(call['date']); // Parse the date correctly
                      String sanitizedTime = call['time']!.replaceAll(RegExp(r'\s+'), ' ').trim();

                      DateTime scheduledDateTime = DateFormat("yyyy-MM-dd h:mm a").parse(
                        "${call['date']} $sanitizedTime",
                      );

                      print("Date string: $scheduledDateTime");

                      bool isCallTimeReached = DateTime.now().isAfter(scheduledDateTime);
                      bool isCallOlderThanOneHour = DateTime.now().difference(scheduledDateTime).inHours >= 1;
// Check if the user is in joinedUsers list
                      bool isUserJoined = call['joinedUsers'] != null &&
                          (call['joinedUsers'] as List).contains(controller.loggedInUserid.value);

                      // Remove the call if it's older than 1 hour
                      // Determine if the call should be deleted
                      // Calculate the exact expiration time for Imam Calls
                      DateTime expirationTimeForImamCalls = scheduledDateTime.add(Duration(minutes: selectedDuration));

                      bool shouldDeleteCall = isImamCall
                          ? DateTime.now().isAfter(expirationTimeForImamCalls)  // Delete after the selected duration for Imam Calls
                          : isCallOlderThanOneHour;  // Keep the existing condition for other calls

                      // if (isCallOlderThanOneHour) {
                      //   deleteCallByCallerId(call['callerId']);
                      //   print("Call removed from database: ${call['callerId']}");
                      //   // return SizedBox();  // Return an empty widget to not display this call
                      // }
                      // Remove the call based on the updated condition
                      if (shouldDeleteCall) {
                        deleteCallByCallerId(call['callerId']);
                        print("Call removed from database: ${call['callerId']}");
                      }

                      return Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(h/90),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                // crossAxisAlignment: CrossAxisAlignment.start, // Align items to top
                                children: [
                                  CircleAvatar(
                                    backgroundColor: kPrimaryColor,
                                    radius: 30, // Adjust size as needed
                                    child: Text(
                                      initial.capitalize??"", // Display the first letter of `requestedByName`
                                      style: AppTextstyle.whitemidlarge,
                                    ),
                                  ),
                                   SizedBox(width: w/40),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          requestedByName.capitalize??"", // Display full name
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          'Call requested by ${requestedByName.capitalize??""}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.black54,
                                          ),
                                        ),
                                        SizedBox(height: h/90),
                                        Wrap(
                                          spacing: 5,
                                          children: [
                                            Text(
                                              formattedDate,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.black87,
                                              ),
                                            ),
                                            Text(
                                              call['time'] as String? ?? 'No Time',
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 5),
                                        call['scheduledById'] == controller.loggedInUserid
                                            ?SizedBox(): Row(
                                          children: [
                                            Text(
                                              "Schedule With: ",
                                              style: AppTextstyle.blacksmall12,
                                            ),
                                            Text(
                                              call['scheduledByName'],
                                              style: AppTextstyle.primarysmall16,
                                            ),
                                          ],
                                        ),

                                        // _buildParticipantsAvatars(
                                        //   (call['scheduledByName'] ??""),
                                        //   context,
                                        // ),
                                        SizedBox(height: h/90),
                                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text("Meeting ID",style: AppTextstyle.primarysmall,),
                                            GestureDetector(
                                              onTap: () {
                                                // Copy the Meeting ID to clipboard
                                                print("Schedule By  "+ ScheduleById);
                                                // print("Schedule By  "+ Sc);
                                                Clipboard.setData(ClipboardData(text: call['callerId'] as String? ?? 'No Id'));
                                                Get.snackbar(
                                                  "Copied",
                                                  "Meeting ID copied to clipboard",
                                                  backgroundColor: Colors.orange,
                                                  colorText: Colors.white,
                                                  snackPosition: SnackPosition.BOTTOM,
                                                );
                                              },
                                              child: Text(
                                                call['callerId'] as String? ?? 'No Id',
                                                style: AppTextstyle.primarysmall.copyWith(
                                                  decoration: TextDecoration.underline, // Optional underline to indicate copy action
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),

                                      ],
                                    ),
                                  ),
                                ],
                              ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // When time is reched then only buttion show
                                // if (isCallTimeReached)
                                  if (isCallTimeReached)

                            TextButton.icon(
                        icon: const Icon(Icons.video_call_sharp, color: Colors.green),
                        label: Text(
                          'Join Call',
                          style: AppTextstyle.greensmall,
                        ),
                        onPressed: () async {
                          _showConfirmationDialog(
                            context,
                            title: 'Join Call',
                            content: 'Are you sure you want to join the call?',
                            confirmAction: () async {
                              final loggedInUserId = controller.loggedInUserid.value;
                              final loggedInUserName = controller.loggedInUserName.value;
                              final callerId = call['callerId'] as String? ?? '';

                              if (callerId.isEmpty) {
                                Get.snackbar(
                                  "Error",
                                  "Required call details are missing.",
                                  backgroundColor: Colors.red,
                                  colorText: Colors.white,
                                );
                                return;
                              }

                              final requestedById = call['requestedById'] as String? ?? '';
                              final scheduledById = call['scheduledById'] as String? ?? '';
                              final imamId = call['ImamID'] as String? ?? '';

                              print(["Schedule By Id = ", scheduledById]);

                              // Get the list of participants excluding the one who starts the call
                              final participantIDs = <String>[];
                              if (requestedById.isNotEmpty && requestedById != loggedInUserId) {
                                participantIDs.add(requestedById);
                              }
                              if (scheduledById.isNotEmpty && scheduledById != loggedInUserId) {
                                participantIDs.add(scheduledById);
                              }

                              // ✅ Ensure user is added to the participants list when joining or rejoining
                              await controller.addUserToParticipants(callerId, loggedInUserId);
                              await controller.addUserToJoinedUsers(callerId, loggedInUserId);

                              // ✅ Check if the call is already in progress and update status if necessary
                              final ongoingCallSnapshot = await FirebaseFirestore.instance
                                  .collection('ScheduledCalls')
                                  .where('callerId', isEqualTo: callerId)
                                  .where('status', isEqualTo: 'in-progress')
                                  .get();

                              if (ongoingCallSnapshot.docs.isEmpty) {
                                // If no call is in progress, mark it as started
                                await FirebaseFirestore.instance
                                    .collection('ScheduledCalls')
                                    .where('callerId', isEqualTo: callerId)
                                    .get()
                                    .then((snapshot) {
                                  if (snapshot.docs.isNotEmpty) {
                                    snapshot.docs.first.reference.update({
                                      'status': 'in-progress',
                                      'startedAt': Timestamp.now(),
                                      'startedById': loggedInUserId,
                                      'startedByName': loggedInUserName,
                                    });
                                  }
                                });

                                await FirebaseFirestore.instance
                                    .collection('ImamCalls')
                                    .where('callerId', isEqualTo: callerId)
                                    .get()
                                    .then((snapshot) {
                                  if (snapshot.docs.isNotEmpty) {
                                    snapshot.docs.first.reference.update({
                                      'status': 'in-progress',
                                      'startedAt': Timestamp.now(),
                                      'startedById': loggedInUserId,
                                      'startedByName': loggedInUserName,
                                    });
                                  }
                                });
                              }

                              // ✅ Notify participants about the user joining
                              for (String userId in participantIDs) {
                                try {
                                  DocumentSnapshot userDoc = await FirebaseFirestore.instance
                                      .collection('users')
                                      .doc(userId)
                                      .get();

                                  if (userDoc.exists && userDoc.data() != null) {
                                    Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
                                    String? playerId = userData['onesignal_player_id'];

                                    if (playerId != null) {
                                      await NotificationService().sendOneSignalNotification(
                                        playerId.toString(),
                                        "$loggedInUserName joined the scheduled call",
                                        "$loggedInUserName Joined",
                                        "callSchedule",
                                      );
                                    } else {
                                      print("[INFO] No OneSignal player ID found for user ID: $userId");
                                    }
                                  }
                                } catch (e) {
                                  print("[ERROR] Failed to fetch user data for notification: $e");
                                }
                              }
                              if (imamId == loggedInUserId) {
                                for (String userId in participantIDs) {
                                  try {
                                    DocumentSnapshot userDoc = await FirebaseFirestore.instance
                                        .collection('users')
                                        .doc(userId)
                                        .get();

                                    if (userDoc.exists && userDoc.data() != null) {
                                      Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
                                      String? userOneSignalToken = userData['onesignal_player_id'];

                                      if (userOneSignalToken != null) {
                                        await NotificationService().sendOneSignalNotification(
                                          userOneSignalToken.toString(),
                                          "Imam $loggedInUserName joined the scheduled call",
                                          "Schedule Call",
                                          "callSchedule",
                                        );
                                      } else {
                                        print("[INFO] No OneSignal player ID found for user ID: $userId");
                                      }
                                    }
                                  } catch (e) {
                                    print("[ERROR] Failed to fetch user data for notification: $e");
                                  }
                                }
                              }


                              // ✅ Notify Imam if they are involved
                              // ✅ Notify Imam only if Imam is not the one who scheduled the call
                              if (imamId.isNotEmpty && imamId != loggedInUserId && imamId != scheduledById) {
                                try {
                                  DocumentSnapshot imamDoc = await FirebaseFirestore.instance
                                      .collection('imams')
                                      .doc(imamId)
                                      .get();

                                  if (imamDoc.exists && imamDoc.data() != null) {
                                    Map<String, dynamic> imamData = imamDoc.data() as Map<String, dynamic>;
                                    String? imamOneSignalToken = imamData['onesignal_player_id'];

                                    if (imamOneSignalToken != null) {
                                      await NotificationService().sendOneSignalNotification(
                                        imamOneSignalToken.toString(),
                                        "You have an incoming video call from $loggedInUserName",
                                        "Scheduled Call",
                                        "callSchedule",
                                      );
                                    } else {
                                      print("[INFO] No OneSignal player ID found for Imam ID: $imamId");
                                    }
                                  }
                                } catch (e) {
                                  print("[ERROR] Failed to fetch Imam data for notification: $e");
                                }
                              }

                              // ✅ Send call invitation via Zego
                              ZegoSendCallInvitationButton(
                                isVideoCall: true,
                                resourceID: "zegouikit_call",
                                invitees: [
                                  ZegoUIKitUser(
                                    id: scheduledById,
                                    name: call['scheduledByName'] ?? 'Guest',
                                  ),
                                ],
                              );

                              // ✅ Navigate to Video Call Screen
                              Get.to(() => VideoConferencePage(
                                conferenceID: callerId,
                                userid: loggedInUserId,
                                username: loggedInUserName.isNotEmpty ? loggedInUserName : 'Guest User',
                                participantIDs: participantIDs,
                                ScheduleById: scheduledById,
                                ScheduleByName: call['scheduledByName'] ?? '',
                              ));
                            },
                          );
                        },
                      ),

                      // Show "Cancel Call" button for both genders
                                TextButton.icon(
                                  icon: const Icon(Icons.cancel, color: Colors.red),
                                  label: const Text(
                                    'Cancel call',
                                    style: TextStyle(color: Colors.red),
                                  ),
                                  onPressed: () {
                                    _showConfirmationDialog(
                                      context,
                                      title: 'Cancel Call',
                                      content: 'Are you sure you want to cancel this call?',
                                      confirmAction: () {
                                        controller.cancelAndDeleteScheduledCall(call['callerId']);
                                      },
                                    );
                                  },
                                ),


                              ],
                            ),


// Show waiting text for males
                              if (!isCallTimeReached)
                                Center(
                                  child: Text("You can Start call only at schedule time"),
                                )



                            ],
                          ),
                        ),
                      );
                    },
                  );

          },
            )),
      )
    );

  }

  // Function to create overlapping participant avatars
  Widget _buildParticipantsAvatars( participants, BuildContext context) {
    final displayLimit = 3;
    List<Widget> avatarWidgets = [];

    for (int i = 0; i < participants.length && i < displayLimit; i++) {
      avatarWidgets.add(Positioned(
        left: i * 25,
        child: GestureDetector(
          onTap: () {
            _showParticipantPopup(participants[i], context);
          },
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.purple.shade200,
            child: Text(
              participants[i].substring(0, 1),
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ));
    }

    if (participants.length > displayLimit) {
      avatarWidgets.add(Positioned(
        left: displayLimit * 25,
        child: GestureDetector(
          onTap: () {
            _showMoreParticipantsPopup(
                participants.skip(displayLimit).toList(), context);
          },
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.purple.shade100,
            child: Text(
              '+${participants.length - displayLimit}',
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ),
      ));
    }

    // Create a string of all participant names
    final participantsString = participants.join(", ");

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 40,
          width: (displayLimit * 25) + 40,
          child: Stack(children: avatarWidgets),
        ),
        const SizedBox(height: 8), // Optional spacing
        Text(
          participantsString,
          style: TextStyle(fontSize: 14, color: Colors.black87),
          overflow: TextOverflow.ellipsis, // Handle long lists gracefully
        ),
      ],
    );
  }

  void _showParticipantPopup(String participant, BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: Text(participant),
        content: Text('Participant details here.'),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showMoreParticipantsPopup(List<dynamic> extraParticipants, BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Additional Participants'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: extraParticipants.map((participant) {
            return ListTile(
              title: Text(participant as String),
            );
          }).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
void _showConfirmationDialog(BuildContext context,
    {required String title,
      required String content,
      required VoidCallback confirmAction}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
              confirmAction(); // Execute the confirmed action
            },
            child: const Text('Confirm'),
          ),
        ],
      );
    },
  );
}


Future<void> deleteCallByCallerId(String callerId) async {
  try {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    // Query and delete from ScheduledCalls
    QuerySnapshot scheduledCallsSnapshot = await firestore
        .collection('ScheduledCalls')
        .where('callerId', isEqualTo: callerId)
        .get();

    for (var doc in scheduledCallsSnapshot.docs) {
      await firestore.collection('ScheduledCalls').doc(doc.id).delete();
      print("Deleted from ScheduledCalls: ${doc.id}");
    }

    // Query and delete from ImamCalls
    QuerySnapshot imamCallsSnapshot = await firestore
        .collection('ImamCalls')
        .where('callerId', isEqualTo: callerId)
        .get();

    for (var doc in imamCallsSnapshot.docs) {
      await firestore.collection('ImamCalls').doc(doc.id).delete();
      print("Deleted from ImamCalls: ${doc.id}");
    }

  } catch (e) {
    print("Error deleting call: $e");
  }
}

