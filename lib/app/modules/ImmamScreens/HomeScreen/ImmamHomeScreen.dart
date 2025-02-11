import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:intl/intl.dart';
import '../../../utils/AppWidgets.dart';
import '../../../utils/appImages.dart';
import '../../MyScheduled/myScheduleCallScreen.dart';
import '../../femaleVideoCall/videocall.dart';
import '../Addavailability/imaamAvailabilitySlotScreen.dart';
import '../EditSlot/editSlotScreen.dart';
import 'immamHomeController.dart';

class ImmamHomeScreen extends GetView<ImmamHomeController> {
  final ImmamHomeController controller = Get.put(ImmamHomeController());

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    // controller.reloadData();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.reloadData();
    });
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: h / 8,
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        title: Row(
          children: [
            Obx(() {
              if (controller.loggedInImmamProfilePic.isEmpty) {
                // Show asset image if the URL is empty
                return CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(Appimages.ImammProfile),
                );
              } else {
                // Show loader until the network image is fully loaded
                return CircleAvatar(
                  radius: 30,
                  child: ClipOval(
                    child: Image.network(
                      controller.loggedInImmamProfilePic.value,
                      fit: BoxFit.cover,
                      width: 60, // Adjust according to CircleAvatar radius
                      height: 60,
                      loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) {
                          return child; // Image is fully loaded
                        } else {
                          return Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded / (loadingProgress.expectedTotalBytes ?? 1)
                                  : null,
                            ),
                          );
                        }
                      },
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback to asset image in case of error
                        return Image.asset(
                          Appimages.ImammProfile,
                          fit: BoxFit.cover,
                          width: 60,
                          height: 60,
                        );
                      },
                    ),
                  ),
                );
              }
            }),

            const SizedBox(width: 15),
            Expanded(
              // Ensure the text wraps within the available space
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(() => Text(
                        controller.loggedInImmamName.value,
                        style: AppTextstyle.whitelarge,
                        maxLines: 1, // Restrict name to a single line
                        overflow:
                            TextOverflow.ellipsis, // Handle overflow gracefully
                      )),
                  const SizedBox(height: 5),
                  Obx(() => Text(
                        controller.loggedInImmamAddress.value,
                        style: AppTextstyle.whitesmallmid,
                        maxLines:
                            2, // Restrict address to two lines (adjust as needed)
                        overflow: TextOverflow
                            .ellipsis, // Ellipsis for overflowing text
                        softWrap: true, // Allow text wrapping
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(
              color: kPrimaryColor,
              strokeWidth: 5.0,
            ),
          );
        } else {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: h * 0.02),

                  // Upcoming Appointments Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Upcoming Appointments',
                          style: AppTextstyle.primarysmall),
                      TextButton(
                        onPressed: () {
                          Get.to(MyScheduleCallScreen());
                          // Handle "View All" action
                        },
                        child: Text('View All',
                            style: AppTextstyle.greysmallunderline),
                      ),
                    ],
                  ),

                  // Appointment Cards
                  Obx(
                    () {
                      if (controller.isLoading.value) {
                        return Center(
                            child:
                                CircularProgressIndicator()); // Show loading indicator
                      }
                      if (controller.scheduledCalls.isEmpty) {
                        return Center(
                            child: Text('No scheduled calls available.'));
                      }

                      return ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: controller.scheduledCalls.length,
                        itemBuilder: (context, index) {
                          var call = controller.scheduledCalls[index];
                          String requestedByName =
                              call['requestedByName'] as String? ?? 'Unknown';
                          String initial = requestedByName.isNotEmpty
                              ? requestedByName[0]
                              : 'N/A';

                          return Card(
                            margin: const EdgeInsets.only(bottom: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(h / 90),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    // crossAxisAlignment: CrossAxisAlignment
                                    //     .start, // Align items to top
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: kPrimaryColor,
                                        radius: 30, // Adjust size as needed
                                        child: Text(
                                          initial.capitalize??"", // Display the first letter of `requestedByName`
                                          style: AppTextstyle.whitemidlarge,
                                        ),
                                      ),
                                      SizedBox(width: w / 30),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              requestedByName, // Display full name
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              'Call requested by $requestedByName',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey,
                                              ),
                                            ),
                                            SizedBox(height: h / 90),
                                            Wrap(
                                              spacing: 5,
                                              children: [
                                                Text(
                                                  call['date'] as String? ??
                                                      'No Date',
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                                Text(
                                                  call['time'] as String? ??
                                                      'No Time',
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: h / 90),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  "Meeting ID",
                                                  style:
                                                      AppTextstyle.primarysmall,
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    // Copy the Meeting ID to clipboard
                                                    Clipboard.setData(
                                                        ClipboardData(
                                                            text: call['callerId']
                                                                    as String? ??
                                                                'No Id'));
                                                    Get.snackbar(
                                                      "Copied",
                                                      "Meeting ID copied to clipboard",
                                                      backgroundColor:
                                                          Colors.orange,
                                                      colorText: Colors.white,
                                                      snackPosition:
                                                          SnackPosition.BOTTOM,
                                                    );
                                                  },
                                                  child: Text(
                                                    call['callerId']
                                                            as String? ??
                                                        'No Id',
                                                    style: AppTextstyle
                                                        .primarysmall
                                                        .copyWith(
                                                      decoration: TextDecoration
                                                          .underline, // Optional underline to indicate copy action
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextButton.icon(
                                        icon: const Icon(Icons.cancel,
                                            color: Colors.red),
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
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                  SizedBox(height: h * 0.01),

                  // Availability Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('My Availability', style: AppTextstyle.primarysmall),
                    ],
                  ),

                  // Availability Schedule Card for Pre-Marital Consultation - 30 Minutes
                  Container(
                    padding: EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Pre-Marital Consultation",
                          style: AppTextstyle.blackmid,
                          textAlign: TextAlign.start,
                        ),
                        _buildAvailabilityScheduleCard(
                          sessionType: 'Pre-Marital Consultations',
                          sessionSubType: '30-Minute Sessions',
                          slots: controller.thirtyMinConsultations,
                          // onEditTap: () {
                          //   Get.to(editSlotScreen());
                          // },
                          onViewAllTap: () {
                            Get.to(ImaamAvailabilityScreen());
                          },
                        ),
                      ],
                    ),
                  ),
                  Divider(thickness: 1, color: Colors.grey.shade300),

                  // Availability Schedule Card for Pre-Marital Consultation - 50 Minutes

                  // Availability Schedule Card for Pre-Marital Consultation - 50 Minutes
                  _buildAvailabilityScheduleCard(
                    sessionType: 'Pre-Marital Consultations',
                    sessionSubType: '50-Minute Sessions',
                    slots: controller.fiftyMinConsultations,
                    // onEditTap: () {
                    //   Get.to(editSlotScreen());
                    // },
                    onViewAllTap: () {
                      Get.to(ImaamAvailabilityScreen());
                    },
                  ),

                  Divider(thickness: 1, color: Colors.grey.shade300),
                  Divider(thickness: 1, color: Colors.grey.shade300),

                  // Wali Schedule Card
                  // Wali Schedule Card
                  _buildAvailabilityScheduleCard(
                    sessionType: 'Wali Consultations',
                    sessionSubType: 'Wali Consultations',
                    slots: controller.waliConsultations,
                    // onEditTap: () {
                    //   Get.to(editSlotScreen());
                    // },
                    onViewAllTap: () {
                      Get.to(ImaamAvailabilityScreen());
                    },
                  ),

                  // Button to Edit Slots
                  SizedBox(height: h / 50),
                  InkWell(
                    onTap: () {
                      Get.to(ImaamAvailabilityScreen());
                    },
                    child: Center(
                      child: Container(
                        height: h / 18,
                        width: w / 1.1,
                        decoration: BoxDecoration(
                          color: kPrimaryColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: AppTextNunito(
                            text: "Add Slots",
                            style: AppTextstyle.whitelarge,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: h / 10),
                ],
              ),
            ),
          );
        }
      }),
    );
  }

  Widget _buildAvailabilityScheduleCard({
    required String sessionType,
    required String sessionSubType,
    required List<Map<String, dynamic>> slots,
    // required VoidCallback onEditTap,
    required VoidCallback onViewAllTap,
  }) {
    // Convert slots to availableDates format expected by AvailabilityScheduleCard
    List<Map<String, dynamic>> availableDates = [];
    Map<String, List<String>> datesMap = {};

    for (var slot in slots) {
      DateTime dateTime = (slot['dateTime'] as Timestamp).toDate();
      String date = DateFormat('MM/dd/yyyy, EEEE').format(dateTime);
      String time = DateFormat('hh:mm a').format(dateTime);

      if (datesMap.containsKey(date)) {
        datesMap[date]!.add(time);
      } else {
        datesMap[date] = [time];
      }
    }

    // Transform datesMap into the expected format
    availableDates = datesMap.entries
        .map((entry) => {'date': entry.key, 'times': entry.value})
        .toList();

    return AvailabilityScheduleCard(
      sessionType: sessionType,
      sessionSubType: sessionSubType,
      availableDates: availableDates,
      // onEditTap: onEditTap,
      onViewAllTap: onViewAllTap,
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