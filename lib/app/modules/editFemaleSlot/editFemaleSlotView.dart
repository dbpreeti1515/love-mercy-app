import 'package:flutter/material.dart';
import 'package:flutter_time_picker_spinner/flutter_time_picker_spinner.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/navbar.dart';
import 'package:intl/intl.dart';
import 'package:timezone_dropdown/timezone_dropdown.dart';

import '../../utils/AppColour.dart';
import '../../utils/AppWidgets.dart';
import '../../utils/appStyle.dart';
import '../waliCall/needaWali.dart';
import 'editFemaleController.dart';

class EditFemaleSlotScreen extends GetView<EditFemaleSlotController> {
  final EditFemaleSlotController controller =
      Get.put(EditFemaleSlotController());

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("My Availability", style: AppTextstyle.whitemidlarge),
        backgroundColor: kPrimaryColor,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Display added time slots grouped by date
            Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: controller.timeSlotsByDate.entries.map((entry) {
                    String dateFormatted = DateFormat('dd MMM yyyy')
                        .format(DateTime.parse(entry.key));
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Display the date as a heading
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child:
                              Text(dateFormatted, style: AppTextstyle.blackmid),
                        ),
                        // Display all time slots for this date
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: entry.value.map((slot) {
                            return Chip(
                              label: Text(slot,
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold)),
                              backgroundColor: Colors.white,
                              shape: StadiumBorder(
                                  side: BorderSide(color: Colors.orange)),
                              deleteIcon:
                                  Icon(Icons.close, color: Colors.orange),
                              onDeleted: () =>
                                  controller.removeTimeSlot(entry.key, slot),
                            );
                          }).toList(),
                        ),
                      ],
                    );
                  }).toList(),
                )),
            Text("Select Date:", style: AppTextstyle.blackmid),
            CalendarWidget(
              onDateSelected: (selectedDate, _) {
                controller.updateSelectedDate(selectedDate);
              },
            ),
            SizedBox(height: h / 30),

            Text("Select Time:", style: AppTextstyle.blackmid),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: controller.toggleFromTimePickerVisibility,
                    child: AbsorbPointer(
                      child: CustomTextFormField(
                        controller: controller.fromTimeController,
                        hintText: "From Time",
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Text("To", style: AppTextstyle.greyysmall),
                SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: controller.toggleToTimePickerVisibility,
                    child: AbsorbPointer(
                      child: CustomTextFormField(
                        controller: controller.toTimeController,
                        hintText: "To Time",
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Obx(() {
              if (controller.isFromTimePickerVisible.value) {
                return buildTimePicker(context, (time) {
                  controller.updateFromTime(time);
                  controller.fromTimeController.text =
                      DateFormat.jm().format(time);
                });
              } else {
                return SizedBox.shrink();
              }
            }),

            Obx(() {
              if (controller.isToTimePickerVisible.value) {
                return buildTimePicker(context, (time) {
                  controller.updateToTime(time);
                  controller.toTimeController.text =
                      DateFormat.jm().format(time);
                });
              } else {
                return SizedBox.shrink();
              }
            }),
            SizedBox(height: h / 30),

            _buildTimezoneDropdown(),
            SizedBox(height: h / 30),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButton(
                    text: "Add Slot",
                    onTap: () {
                      controller.addNewSlot();
                    },
                    height: h / 15,
                    width: w / 2.5,
                    textStyle: AppTextstyle.whitemid),
                CustomButton(
                  text: "Save Availability",
                  onTap: () async {
                    try {
                      await controller.addNewSlot();
                      await controller.saveAvailability();
                      // await Get.to(CustomNavigationBar());
                      // Get.snackbar("Success", "Availability saved successfully.");
                    } catch (e) {
                      print(e.toString());
                      // Get.snackbar("Error", "Failed to save availability: $e");
                    }
                  },
                  height: h / 15,
                  width: w / 2.5,
                  textStyle: AppTextstyle.whitemid,
                )

              ],
            ),
            SizedBox(height : h/50),

          ],
        ),
      ),
    );
  }

  Widget buildTimePicker(
      BuildContext context, Function(DateTime) onTimeChange) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text("Hours", style: AppTextstyle.blackmid),
              Text("Minutes", style: AppTextstyle.blackmid),
              Text("AM/PM", style: AppTextstyle.blackmid),
            ],
          ),
          SizedBox(height: h / 60),
          TimePickerSpinner(
            is24HourMode: false,
            normalTextStyle: AppTextstyle.blackmid,
            highlightedTextStyle: AppTextstyle.primaryMidsmall,
            spacing: w / 4,
            itemHeight: 60,
            isForce2Digits: true,
            onTimeChange: onTimeChange,
          ),
        ],
      ),
    );
  }

  Widget _buildTimezoneDropdown() {
    return Row(
      children: [
        Expanded(
          child: TimezoneDropdown(
            hintText: 'Select Timezone',
            inputLineColor: Colors.orange,
            onTimezoneSelected: (String timeZone) {
              controller.selectedTimeZone.value = timeZone;
            },
          ),
        )
      ],
    );
  }
}
