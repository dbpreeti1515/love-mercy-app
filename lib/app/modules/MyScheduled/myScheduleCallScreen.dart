import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

import 'mySchedulecCallController.dart';

class MyScheduleCallScreen extends GetView<MyschedulecallController> {
  final MyschedulecallController controller = Get.put(MyschedulecallController());

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          return ListView.builder(
            itemCount: controller.scheduledCalls.length,
            itemBuilder: (context, index) {
              var call = controller.scheduledCalls[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CircleAvatar(
                            backgroundColor: kPrimaryColor,
                            radius: h * 0.04,
                            child: Text(
                              call['initial'] as String,
                              style: AppTextstyle.whitemidlarge,
                            ), // Cast to String
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                call['name'] as String, // Cast to String
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                call['role'] as String, // Cast to String
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                '${call['date'] as String}, ${call['time'] as String}', // Cast to String
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black87),
                              ),
                              const SizedBox(height: 5),
                              // Overlapping Participants Avatar List
                              _buildParticipantsAvatars(
                                  call['participants'] as List<dynamic>, context),
                              const SizedBox(height: 10),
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
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }

  // Function to create overlapping participant avatars
  Widget _buildParticipantsAvatars(List<dynamic> participants, BuildContext context) {
    final displayLimit = 3; // Show up to 3 participants directly
    List<Widget> avatarWidgets = [];

    for (int i = 0; i < participants.length && i < displayLimit; i++) {
      avatarWidgets.add(Positioned(
        left: i * 25, // Adjust the overlap spacing
        child: GestureDetector(
          onTap: () {
            // Show popup near avatar
            _showParticipantPopup(participants[i] as String, context);
          },
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.purple.shade200,
            child: Text(
              participants[i].substring(0, 1), // Display the initial
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ));
    }

    if (participants.length > displayLimit) {
      avatarWidgets.add(Positioned(
        left: displayLimit * 25, // Adjust overlap spacing for the "+N" circle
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

    return Container( height: 40, // Adjust height to fit your design
        width: (displayLimit * 25) + 40,
        child: Stack(children: avatarWidgets));
  }

  // Function to show a popup with participant name near avatar
  void _showParticipantPopup(String participant, BuildContext context) {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

    // Ensure the context is directly associated with a RenderBox
    final RenderBox box = context.findRenderObject() as RenderBox;

    if (box is RenderBox) {
      final Offset position = box.localToGlobal(Offset.zero, ancestor: overlay);

      Get.dialog(
        Positioned(
          top: position.dy - 50, // Adjust popup position as necessary
          left: position.dx + 30,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Text(participant, style: TextStyle(fontSize: 16)),
            ),
          ),
        ),
      );
    } else {
      // Fallback in case the context is not found as expected
      Get.snackbar('Error', 'Could not determine the position for the popup.');
    }
  }

  // Function to show a popup with extra participants
  void _showMoreParticipantsPopup(
      List<dynamic> extraParticipants, BuildContext context) {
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
