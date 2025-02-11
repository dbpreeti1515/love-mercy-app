import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/femaleVideoCall/femaleVideocallController.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';

import '../../../navbar.dart';

class FemalevideocallView extends GetView<FemalevideocallController> {
  final String requestedByName;
  final String requestedbyId;
  final String callRequestId;
  final String date;
  final String time;
  final List<String> invitees;

  FemalevideocallView({
    required this.requestedByName,
    required this.requestedbyId,
    required this.callRequestId,
    required this.date,
    required this.time,
    required this.invitees,
  });

  @override

  // Date Format(MM/DD/YYYY)

  String _formatDate(String originalDate) {
    try {
      final parsedDate = DateTime.parse(originalDate);
      // List of month names
      const monthNames = [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December'
      ];

      String monthName = monthNames[parsedDate.month - 1];
      return "$monthName ${parsedDate.day}, ${parsedDate.year}";
    } catch (e) {
      print("Error parsing date: $e");
      return originalDate; // Return the original date if parsing fails
    }
  }

  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    final controller = Get.put(FemalevideocallController());

    controller.fetchUserData();
    controller.subscribeToUserSubscriptionSchedule();
    // controller.fetchUserSubscriptionSchedule();

    return Scaffold(
      appBar: AppBar(
        title: Text("Call Details", style: AppTextstyle.whitemid),
        backgroundColor: kPrimaryColor,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.all(w / 20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 20),
                  _buildDateTimeSection(),
                  const SizedBox(height: 20),
                  _buildAddImamOption(controller),
                  const SizedBox(height: 20),
                  Obx(() {
                    if (controller.addImam.value) {
                       if (controller.imamSchedule.isEmpty) {
                        return Center(
                          child: Column(
                            children: [
                              Text(
                                "No Imam subscribed. Please subscribe to an Imam to schedule a call.",
                                style: AppTextstyle.greysmall15,
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: h / 90),
                              CustomButton(
                                  text: "Add Imam",
                                  onTap: () {
                                    Navigator.of(context).push(MaterialPageRoute(
                                      builder: (_) =>
                                          CustomNavigationBar(initialIndex: 3),
                                    ));
                                  },
                                  height: h / 20,
                                  width: w / 2.5,
                                  textStyle: AppTextstyle.whitemid)
                            ],
                          ),
                        );
                      } else {
                        return _buildSubscribedImamDetails(controller);
                      }
                    } else {
                      return SizedBox.shrink();
                    }
                  }),
                  const SizedBox(height: 20),
                  _buildActionButtons(controller, h, w),
                ],
              ),
            ),
          ),
          Obx(() {
            if (controller.isScheduling.value) {
              return Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.black.withOpacity(0.5), // Semi-transparent background
                child: Center(
                  child: CircularProgressIndicator(
                    color: kPrimaryColor,
                  ),
                ),
              );
            } else {
              return SizedBox.shrink();
            }
          }),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Center(
          child: Text(
            'Requested by $requestedByName',
            style: AppTextstyle.blackmid17,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          'Review call details below.',
          style: AppTextstyle.greysmall15,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildDateTimeSection() {
    String formattedDate = _formatDate(date);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Date: $formattedDate", style: AppTextstyle.blacksmall),
        SizedBox(height: 10),
        Text("Time: $time", style: AppTextstyle.blacksmall),
        const Divider(),
      ],
    );
  }

  Widget _buildAddImamOption(FemalevideocallController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Do you want to add an Imam?", style: AppTextstyle.blacksmall),
        Row(
          children: [
            Obx(() {
              return Radio<bool>(
                value: true,
                groupValue: controller.addImam.value,
                onChanged: (value) => controller.addImam.value = value!,
              );
            }),
            Text("Yes", style: AppTextstyle.blacksmall),
            Obx(() {
              return Radio<bool>(
                value: false,
                groupValue: controller.addImam.value,
                onChanged: (value) => controller.addImam.value = value!,
              );
            }),
            Text("No", style: AppTextstyle.blacksmall),
          ],
        ),
      ],
    );
  }

  Widget _buildSubscribedImamDetails(FemalevideocallController controller) {
    final imam = controller.imamSchedule;
    String formattedDate = _formatDate(imam['date']);

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: ListTile(
        leading: Obx(() {
          return Checkbox(
            value: controller.isImamSelected.value,
            onChanged: (isChecked) {
              controller.isImamSelected.value = isChecked!;
              if (isChecked) {
                controller.selectedImamDetails.value = imam;
                print(imam.toString());
              } else {
                // controller.selectedImamDetails.clear();
              }
            },
          );
        }),
        title: Text(
          imam['imamName'] ?? 'Unknown Name',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),
            Text('Time Slot: ${imam['timeSlot']}'),
            Text('Duration: ${imam['duration']} minutes'),
            Text('Date: ${formattedDate} '),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(
      FemalevideocallController controller, double h, double w) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildCancelButton(h, w),
        _buildJoinCallButton(controller, h, w),
      ],
    );
  }

  Widget _buildCancelButton(double h, double w) {
    return CustomButton(
      text: "Cancel",
      onTap: () {
        Get.back();
      },
      height: h / 17,
      width: w / 2.6,
      textStyle: AppTextstyle.whitemid,
    );
  }

  Widget _buildJoinCallButton(
      FemalevideocallController controller, double h, double w) {
    return CustomButton(
      text: "Schedule Call",
      onTap: () {
        controller.saveScheduledCallToFirebase(
          callRequestId: callRequestId,
          requestedById: requestedbyId,
          requestedByname: requestedByName,
          date: date,
          time: time,
          ImamID: controller.selectedImamDetails['imamID'],
          ImamName: controller.selectedImamDetails['imamName'],
        );
      },
      height: h / 17,
      width: w / 2.6,
      textStyle: AppTextstyle.whitemid,
    );
  }


}
