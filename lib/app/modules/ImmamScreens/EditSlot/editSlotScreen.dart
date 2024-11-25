import 'package:flutter/material.dart';
import 'package:flutter_time_picker_spinner/flutter_time_picker_spinner.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:intl/intl.dart';
import '../../waliCall/needaWali.dart';
import 'editSlotController.dart';

class editSlotScreen extends GetView<EditSlotController> {
  final EditSlotController controller = Get.put(EditSlotController());
  final TextEditingController timeController = TextEditingController(); // Controller for adding time slot
  final TextEditingController dateController = TextEditingController(); // Controller for showing the selected date

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Edit Slot",
          style: AppTextstyle.whitemidlarge,
        ),
        backgroundColor: kPrimaryColor,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Time Slot Display Section
            SizedBox(height: h / 30),
            Obx(() => Container(
              width: w,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12.withOpacity(0.05),
                    spreadRadius: 2,
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    DateFormat('MM/dd/yyyy, EEEE').format(controller.selectedDate.value),
                    style: AppTextstyle.blackmid,
                  ),
                  SizedBox(height: h / 60),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: controller.availableTimeSlots.map((timeSlot) {
                      return Chip(
                        label: Text(
                          timeSlot,
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        backgroundColor: Colors.white,
                        shape: StadiumBorder(
                          side: BorderSide(
                            color: Colors.orange,
                          ),
                        ),
                        deleteIcon: Icon(Icons.close, color: Colors.orange),
                        onDeleted: () {
                          controller.removeTimeSlot(timeSlot);
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            )),

            SizedBox(height: h / 30),

            // Calendar for selecting a date
            Text("Select Date:", style: AppTextstyle.blackmid),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w / 20),
              child: CalendarWidget(
                // onDateSelected: (selectedDate) {
                //   controller.updateSelectedDate(selectedDate); // Update the selected date in the controller
                //   dateController.text = DateFormat('MM/dd/yyyy').format(selectedDate); // Automatically update the date in the text field
                // },
              ),
            ),

            // Slot duration selection using Toggle Buttons
            SizedBox(height: h / 40),
            Text("Select your available slots:", style: AppTextstyle.blackmid),
            SizedBox(height: h / 40),
            Obx(() => ToggleButtons(
              isSelected: controller.isSelected,
              selectedColor: Colors.black,
              fillColor: Colors.orange.shade200,
              color: Colors.black,
              borderColor: Colors.black12,
              borderRadius: BorderRadius.circular(5),
              renderBorder: true,
              children: [
                Container(
                  height: h / 20,
                  width: w / 2.2,
                  alignment: Alignment.center,
                  child: Text(
                    '30 Mins',
                    style: TextStyle(
                      fontWeight: controller.isSelected[0] ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
                Container(
                  height: h / 20,
                  width: w / 2.2,
                  alignment: Alignment.center,
                  child: Text(
                    '60 Mins',
                    style: TextStyle(
                      fontWeight: controller.isSelected[1] ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ],
              onPressed: (int index) {
                controller.updateSessionSelection(index); // Update selection on toggle
              },
            )),

            SizedBox(height: h / 30),

            // Automatically update date in the text field
            AppTextNunito(text: "Select Date:", style: AppTextstyle.blackmid),
            CustomTextFormField(
              hintText: "Select Date",
              controller: dateController, // Bind the date controller to show selected date
            ),
            SizedBox(height: h / 60),

            // Time Picker
            AppTextNunito(text: "Select Time:", style: AppTextstyle.blackmid),
            GestureDetector(
              onTap: () {
                controller.toggleTimePickerVisibility(); // Toggle visibility when tapped
              },
              child: AbsorbPointer(
                child: CustomTextFormField(
                  controller: timeController, // Bind controller to the field
                  hintText: "Select Time",
                ),
              ),
            ),

            // Show the TimePickerSpinner conditionally
            Obx(() {
              if (controller.isTimePickerVisible.value) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0),
                  child: Column(
                    children: [
                      // Headers for Hours, Minutes, AM/PM
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text("Hours", style: AppTextstyle.blackmid),
                          SizedBox(width: w / 12),
                          Text("Minutes", style: AppTextstyle.blackmid),
                          SizedBox(width: w / 12),
                          Text("AM/PM", style: AppTextstyle.blackmid),
                        ],
                      ),
                      SizedBox(height: h / 60),
                      TimePickerSpinner(
                        is24HourMode: false,
                        normalTextStyle: AppTextstyle.blackmid,
                        highlightedTextStyle: AppTextstyle.primaryMidsmall,
                        spacing: w/4,
                        itemHeight: 60,
                        isForce2Digits: true,
                        onTimeChange: (time) {
                          controller.updateSelectedTime(time);
                          timeController.text = DateFormat.jm().format(time); // Update the time in the text field
                        },
                      ),
                    ],
                  ),
                );
              } else {
                return SizedBox.shrink(); // If the time picker is not visible, return an empty widget
              }
            }),

            SizedBox(height: h / 90),
            AppTextNunito(text: "Time Zone:", style: AppTextstyle.blackmid),
            CustomTextFormField(
              hintText: "Est",
              SufixIcon: Icons.keyboard_arrow_down_outlined,
            ),


            // Add Slot and Delete Slot Buttons
            SizedBox(height: h / 30),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (timeController.text.isNotEmpty) {
                    controller.addNewSlot(timeController.text); // Add the entered time slot
                    timeController.clear(); // Clear the input field after adding
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text("Add Slot", style: AppTextstyle.whitemidlarge),
              ),
            ),
            SizedBox(height: h / 80),
            Center(
              child: OutlinedButton(
                onPressed: () {
                  // Logic to delete slot
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: kPrimaryColor,
                  side: BorderSide(color: kPrimaryColor),
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text("Delete Slot", style: AppTextstyle.primaryMid),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
