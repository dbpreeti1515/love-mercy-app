import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/femaleVideoCall/femaleVideocallView.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import '../../../utils/AppWidgets.dart';
import '../../../utils/appStyle.dart';
import '../../ImmamScreens/immamVideoCall/immamVideoCallView.dart';
import '../../videoCall/videoCallView.dart';
import '../controllers/all_chat_screen_controller.dart';

class AllChatScreenView extends GetView<AllChatScreenController> {
  const AllChatScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    // Ensure controller is initialized
    final controller = Get.put(AllChatScreenController());
    return WillPopScope(
      onWillPop: () async {
        // controller.fetchCallRequests(); // Reload call requests when navigating back
        return true; // Allow back navigation
      },
      child: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: EdgeInsets.only(left: w / 30.0),
            child: Text('Calls',
                style: TextStyle(color: Colors.white, fontSize: 20)),
          ),
          automaticallyImplyLeading: false,
          toolbarHeight: h / 15,
          backgroundColor: kPrimaryColor,
        ),
        body: Obx(() {
          // controller.fetchCallRequests(); // Reload call requests when navigating back

          if (controller.loggeddInUsertype.value == "User") {
            return Column(
              children: [
                SizedBox(height: h / 50),
                _buildToggleButtons(controller, h, w),
                SizedBox(height: h / 50),
                Expanded(
                  child: controller.isImmamCalls.value
                      ? _buildImamCalls(controller)
                      : _buildCallRequests(controller),
                ),
              ],
            );
          } else {
            // Handle other user types or show a message
            return Column(
              children: [
                Expanded(child: _buildImamCalls(controller)),
              ],
            );
          }
        }),
      ),
    );
  }

  Widget _buildToggleButtons(
      AllChatScreenController controller, double h, double w) {
    return Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                // controller.fetchCallRequests(); // Refresh call requests
                controller.isImmamCalls.value = false;
              },
              child: Container(
                height: h / 20,
                width: w / 2.5,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: !controller.isImmamCalls.value
                      ? kPrimaryColor
                      : Colors.white,
                  borderRadius:
                      BorderRadius.horizontal(left: Radius.circular(8)),
                  border: Border.all(color: kPrimaryColor),
                ),
                child: Text(
                  'Call Requests',
                  style: TextStyle(
                    color: !controller.isImmamCalls.value
                        ? Colors.white
                        : kPrimaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                controller.isImmamCalls.value = true;
              },
              child: Container(
                height: h / 20,
                width: w / 2.5,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: controller.isImmamCalls.value
                      ? kPrimaryColor
                      : Colors.white,
                  borderRadius:
                      BorderRadius.horizontal(right: Radius.circular(8)),
                  border: Border.all(color: kPrimaryColor),
                ),
                child: Text(
                  'Imam Calls',
                  style: TextStyle(
                    color: controller.isImmamCalls.value
                        ? Colors.white
                        : kPrimaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ));
  }

  Widget _buildImamCalls(AllChatScreenController controller) {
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

    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      } else if (controller.immamCallRequests.isEmpty) {
        return Center(child: Text("No call requests found.", style: AppTextstyle.primarysmall,));
      } else {
        return ListView.builder(
          itemCount: controller.immamCallRequests.length,
          itemBuilder: (context, index) {
            final callRequest = controller.immamCallRequests[index];
            final invitees = List<String>.from(callRequest['invitees'] ?? []);
            final requestedById = callRequest['requestedBy'];
            final requestedByName =
                controller.userNames[requestedById] ?? "Unknown";
            final callRequestId = callRequest['id'];

            final roleText = requestedById == controller.loggeddInUserId.value
                ? "You requested this call"
                : "$requestedByName requested this call";

            // Check if the user is male or female
            final IsUser =
                controller.loggeddInUsertype.value == 'User';
            return IsUser ?ScheduledCallCardMale(
              initial: requestedByName[0].toUpperCase(),
              name: requestedByName,
              requestTo: callRequest['requestedToName'].toUpperCase() ?? "",
              role: roleText,
              date: callRequest['date'] ?? "Unknown date",
              time: callRequest['timeSlot'] ?? "Unknown time",
              participants: invitees,
              onStartCall: () {
                print("Male user starting the call.");
              },
              onCancelCall: () {
                Get.dialog(
                  AlertDialog(
                    title: Text("Cancel Call"),
                    content: Text(
                        "Are you sure you want to cancel this call?"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Get.back(); // Close the dialog
                        },
                        child: Text("No"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Get.back(); // Close the dialog
                          controller.cancelCall(
                              callRequestId,isImamCall: true); // Cancel the call
                        },
                        child: Text("Yes"),
                      ),
                    ],
                  ),
                );
                print("Cancelled call with $requestedByName");
              },
            ):
            ScheduledCallCard(
              initial: requestedByName[0].toUpperCase(),
              name: requestedByName,
              role: roleText,
              date: _formatDate(callRequest['date'] ?? "Unknown date"),
              time: callRequest['timeSlot'] ?? "Unknown time",
              participants: invitees,
              onStartCall: () {
                Get.to(() => ImmamvideocallView(
                      callRequestId: callRequestId,
                      requestedbyId: requestedById,
                      requestedByName: requestedByName,
                      date: callRequest['date'] ?? "Unknown date",
                      time: callRequest['timeSlot'] ?? "Unknown time",
                      duration: callRequest['duration'].toString() ?? "Unknown time",

                      // invitees: invitees,
                    )); // Refresh when returning
              },
              onCancelCall: () {
                print("Cancelled call with $requestedByName");
                Get.dialog(
                  AlertDialog(
                    title: Text("Cancel Call"),
                    content: Text("Are you sure you want to cancel this call?"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Get.back(); // Close the dialog
                        },
                        child: Text("No"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Get.back(); // Close the dialog
                          controller
                              .cancelCall(callRequestId,isImamCall: true); // Cancel the call
                        },
                        child: Text("Yes"),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      }
    });
  }

  Widget _buildCallRequests(AllChatScreenController controller) {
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

    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator(color: kPrimaryColor,));
      } else if (controller.callRequests.isEmpty) {
        return Center(child: Text("No call requests found.",style: AppTextstyle.primarysmall));
      } else {
        return ListView.builder(
          itemCount: controller.callRequests.length,
          itemBuilder: (context, index) {
            final callRequest = controller.callRequests[index];
            final invitees = List<String>.from(callRequest['invitees'] ?? []);
            final requestedById = callRequest['requestedBy'];
            final requestedByName =
                controller.userNames[requestedById] ?? "Unknown";
            final callRequestId = callRequest['id'];

            final roleText = requestedById == controller.loggeddInUserId.value
                ? "You requested this call"
                : "$requestedByName requested this call";

            // Check if the user is male or female
            final isMale =
                controller.loggedInUserGender.value.toLowerCase() == 'male';


            return isMale
                ? ScheduledCallCardMale(
                    initial: requestedByName[0].toUpperCase(),
                    name: requestedByName,
                    requestTo: callRequest['requestedToName'] ?? "Unknown date",
                    role: roleText,
                    date: _formatDate(callRequest['date'] ?? "Unknown date"),
                    time: callRequest['timeSlot'] ?? "Unknown time",
                    participants: invitees,
                    onStartCall: () {
                      print("Male user starting the call.");
                    },
                    onCancelCall: () {
                      Get.dialog(
                        AlertDialog(
                          title: Text("Cancel Call"),
                          content: Text(
                              "Are you sure you want to cancel this call?"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Get.back(); // Close the dialog
                              },
                              child: Text("No"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Get.back(); // Close the dialog
                                controller.cancelCall(
                                    callRequestId); // Cancel the call
                              },
                              child: Text("Yes"),
                            ),
                          ],
                        ),
                      );
                      print("Cancelled call with $requestedByName");
                    },
                  )
                : ScheduledCallCard(
                    initial: requestedByName[0].toUpperCase(),
                    name: requestedByName,
                    role: roleText,
                    date: _formatDate(callRequest['date'] ?? "Unknown date"),
                    time: callRequest['timeSlot'] ?? "Unknown time",
                    participants: invitees,
                    onStartCall: () {
                      Get.to(() => FemalevideocallView(
                            callRequestId: callRequestId,
                            requestedbyId: requestedById,
                            requestedByName: requestedByName,
                            date: callRequest['date'] ?? "Unknown date",
                            time: callRequest['timeSlot'] ?? "Unknown time",
                            invitees: invitees,
                          )); // Refresh when returning
                    },
                    onCancelCall: () {
                      print("Cancelled call with $requestedByName");
                      Get.dialog(
                        AlertDialog(
                          title: Text("Cancel Call"),
                          content: Text(
                              "Are you sure you want to cancel this call?"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Get.back(); // Close the dialog
                              },
                              child: Text("No"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Get.back(); // Close the dialog
                                controller.cancelCall(
                                    callRequestId); // Cancel the call
                              },
                              child: Text("Yes"),
                            ),
                          ],
                        ),
                      );
                    },
                  );
          },
        );
      }
    });
  }
}
