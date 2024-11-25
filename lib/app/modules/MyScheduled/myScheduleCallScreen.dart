import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../femaleVideoCall/videocall.dart';
import 'mySchedulecCallController.dart';

class MyScheduleCallScreen extends GetView<MyschedulecallController> {
  final MyschedulecallController controller = Get.put(MyschedulecallController());

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    controller.fetchScheduledCalls();
    controller.fetchUserData();

    return Scaffold(
      appBar: AppBar(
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
                      String initial = requestedByName.isNotEmpty ? requestedByName[0] : 'N/A';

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
                                              call['date'] as String? ?? 'No Date',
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
                                        // const SizedBox(height: 5),
                                        // _buildParticipantsAvatars(
                                        //   (call['participants'] as List<dynamic>? ?? []),
                                        //   context,
                                        // ),
                                        SizedBox(height: h/90),
                                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text("Meeting ID",style: AppTextstyle.primarysmall,),
                                            GestureDetector(
                                              onTap: () {
                                                // Copy the Meeting ID to clipboard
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
                                  TextButton.icon(
                                    icon: const Icon(Icons.video_call_sharp, color: kPrimaryColor),
                                    label: Text(
                                      'Start call',
                                      style: AppTextstyle.primarysmall,
                                    ),
                                    onPressed: () {
                                      print("User ID: ${controller.loggedInUserid.value}");
                                      print("Username: ${controller.loggedInUserName.value}");
                                      Get.to(() => VideoConferencePage(
                                        conferenceID: call['callerId'],
                                        userid: controller.loggedInUserid.value,
                                        username: controller.loggedInUserName.value.isNotEmpty
                                            ? controller.loggedInUserName.value
                                            : "Guest User", // Fallback username
                                      ));
                                      // Start call action
                                    },
                                  ),
                                  TextButton.icon(
                                    icon: const Icon(Icons.cancel, color: Colors.red),
                                    label: const Text(
                                      'Cancel call',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                    onPressed: () {
                                      // Cancel call action
                                    },
                                  ),
                                ],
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
  Widget _buildParticipantsAvatars(List<dynamic> participants, BuildContext context) {
    final displayLimit = 3;
    List<Widget> avatarWidgets = [];

    for (int i = 0; i < participants.length && i < displayLimit; i++) {
      avatarWidgets.add(Positioned(
        left: i * 25,
        child: GestureDetector(
          onTap: () {
            _showParticipantPopup(participants[i] as String, context);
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

    return Container(
        height: 40,
        width: (displayLimit * 25) + 40,
        child: Stack(children: avatarWidgets));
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
