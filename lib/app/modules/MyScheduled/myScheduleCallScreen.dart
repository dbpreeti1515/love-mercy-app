import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/femaleVideoCall/videocall.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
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
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    // controller.fetchScheduledCalls();
    // controller.fetchUserData();

    return Scaffold(
      appBar: AppBar(centerTitle: false,
        title: Text('My Scheduled Calls', style: AppTextstyle.whitemid),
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
                      String sourceCollection = call['sourceCollection'] ?? ''; // Retrieve the source collection

                      controller.listenForCallStatus(call['callerId']);
                      print('Listening for callerId: ${call['callerId']}');
                      final isMale = controller.loggedInUserGender.value.toLowerCase() == 'male';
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
                                crossAxisAlignment: CrossAxisAlignment.start, // Align items to top
                                children: [
                                  CircleAvatar(
                                    backgroundColor: kPrimaryColor,
                                    radius: 30, // Adjust size as needed
                                    child: Text(
                                      initial, // Display the first letter of `requestedByName`
                                      style: AppTextstyle.whitemidlarge,
                                    ),
                                  ),
                                   SizedBox(width: w/90),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          requestedByName, // Display full name
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          'Call requested by $requestedByName',
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        SizedBox(height: h/90),
                                        Wrap(
                                          spacing: 5,
                                          children: [
                                            Text(
                                              formattedDate,
                                              style: const TextStyle(
                                                fontSize: 14,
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
                                              style: AppTextstyle.primarysmall16,
                                            ),
                                            Text(
                                              call['scheduledByName'],
                                              style: AppTextstyle.greysmall,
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
                                // If the user is female, show "Start Call" button
                                if (sourceCollection == 'ImamCalls' || !isMale)
                                  TextButton.icon(
                                    icon: const Icon(Icons.video_call_sharp, color: kPrimaryColor),
                                    label: Text(
                                      'Start call',
                                      style: AppTextstyle.primarysmall,
                                    ),
                                    onPressed: () async {
                                      _showConfirmationDialog(
                                        context,
                                        title: 'Start Call',
                                        content: 'Are you sure you want to start the call?',
                                        confirmAction: () async {
                                          // Start call logic here
                                          final callerId = call['callerId'] as String? ?? 'No Caller ID';
                                          final requestedById = call['requestedById'] as String? ?? '';
                                          final scheduledById = call['scheduledById'] as String? ?? '';

                                          final participantIDs = [
                                            if (requestedById.isNotEmpty) requestedById,
                                            if (scheduledById.isNotEmpty) scheduledById,
                                          ];

                                          final invitees = participantIDs
                                              .asMap()
                                              .entries
                                              .map((entry) => ZegoUIKitUser(
                                            id: entry.value,
                                            name: 'Participant ${String.fromCharCode(97 + entry.key)}', // a, b, c, etc.
                                          ))
                                              .toList();

                                          if (participantIDs.isEmpty || callerId.isEmpty) {
                                            Get.snackbar(
                                              "Error",
                                              "Required call details are missing.",
                                              backgroundColor: Colors.red,
                                              colorText: Colors.white,
                                            );
                                            return;
                                          }

                                          await FirebaseFirestore.instance
                                              .collection('ScheduledCalls')
                                              .where('callerId', isEqualTo: callerId)
                                              .get()
                                              .then((snapshot) {
                                            if (snapshot.docs.isNotEmpty) {
                                              snapshot.docs.first.reference.update({
                                                'status': 'in-progress',
                                                'startedAt': Timestamp.now(),
                                                'startedById': controller.loggedInUserid.value, // Track who started the call
                                                'startedByName' : controller.loggedInUserName.value,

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
                                                'startedById': controller.loggedInUserid.value, // Track who started the call
                                                'startedAt': Timestamp.now(),
                                                'startedByName' : controller.loggedInUserName.value,

                                              });
                                            }
                                          });
                                          // await VideoConferencePage(conferenceID: callerId,).initZegoSDK();
                                          Get.to(() => VideoConferencePage(
                                            conferenceID: callerId,
                                            userid: controller.loggedInUserid.value,
                                            username: controller.loggedInUserName.value.isNotEmpty
                                                ? controller.loggedInUserName.value
                                                : 'Guest User',
                                            participantIDs: participantIDs,
                                            ScheduleById: scheduledById,
                                            ScheduleByName: call['scheduledByName'] as String? ?? '',
                                          ));
                                          // Get.to(VideoConferencePage(conferenceID: callerId,userid: controller.loggedInUserid.value,
                                          // username: controller.loggedInUserName.value,));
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
                            if (isMale)
                        Center(
                        child: Text(
                        'Waiting for the call to start...',
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                      ),

                            ],
                          ),
                        ),
                      );
                    },
                  );

          },
            )),
      ));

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



