import 'package:dropdown_timepicker/dropdown_timepicker.dart';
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
      appBar: AppBar(centerTitle: false,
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
            TimeDropdownPicker(),
            SizedBox(height: h / 30),
            Text("Select TimeZone:", style: AppTextstyle.blackmid),

            _buildTimezoneDropdown(),
            SizedBox(height: h / 30),
            CustomButton(
              text: "Save Availability",
              onTap: () async {
                try {
                  bool slotAdded = await controller.addNewSlot();
                  if (slotAdded) {
                    // await controller.saveAvailability();
                    // await Get.to(CustomNavigationBar());
                    // Optional: Provide user feedback on success
                    // Get.snackbar("Success", "Availability saved successfully.");
                  } else {
                    // Optional: Handle case when slot isn't added
                    Get.snackbar("Warning", "Failed to add new slot.");
                  }
                } catch (e) {
                  print(e.toString());
                  // Optional: Provide user feedback on error
                  // Get.snackbar("Error", "Failed to save availability: $e");
                }
              },
              height: h / 15,
              width: w / 2.5,
              textStyle: AppTextstyle.whitemid,
            ),

            SizedBox(height : h/50),


          ],
        ),
      ),
    );
  }
  Widget _buildTimezoneDropdown() {
    return Row(
      children: [
        Expanded(
          child: TimezoneDropdown(
            hintText: 'Select Timezone',
            // inputLineColor: Colors.orange,
            onTimezoneSelected: (String timeZone) {
              controller.selectedTimeZone.value = timeZone;
            },
          ),
        )
      ],
    );
  }

}



class TimeDropdownPicker extends StatefulWidget {
  @override
  State<TimeDropdownPicker> createState() => _TimeDropdownPickerState();
}

class _TimeDropdownPickerState extends State<TimeDropdownPicker> {
  final EditFemaleSlotController controller = Get.find();

  List<String> generateTimeSlots() {
    List<String> timeSlots = [];
    for (int hour = 0; hour < 24; hour++) {
      for (int minute = 0; minute < 60; minute += 5) {
        String period = hour < 12 ? "AM" : "PM";
        int displayHour = hour % 12 == 0 ? 12 : hour % 12;
        String time = "$displayHour:${minute.toString().padLeft(2, '0')} $period";
        timeSlots.add(time);
      }
    }
    return timeSlots;
  }

  @override
  Widget build(BuildContext context) {
    List<String> timeSlots = generateTimeSlots();

    return Obx(() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Select Time", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        if (controller.selectedFromTime.isNotEmpty && controller.selectedToTime.isNotEmpty)
          Text(
            "Selected Time: ${controller.selectedFromTime} - ${controller.selectedToTime}",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        const SizedBox(height: 10),
        Row(
          children: [
            Text("From: ", style: TextStyle(fontSize: 14)),
            const SizedBox(width: 5),
            Expanded(
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(border: OutlineInputBorder()),
                value: controller.selectedFromTime.value.isEmpty ? null : controller.selectedFromTime.value,
                hint: Text("--Select--"),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    controller.updateFromTime(newValue); // ✅ Fix Here
                  }
                },
                items: timeSlots.map((String time) {
                  return DropdownMenuItem<String>(
                    value: time,
                    child: Text(time),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(width: 10),
            Text("To: ", style: TextStyle(fontSize: 14)),
            const SizedBox(width: 5),
            Expanded(
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(border: OutlineInputBorder()),
                value: controller.selectedToTime.value.isEmpty ? null : controller.selectedToTime.value,
                hint: Text("--Select--"),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    controller.updateToTime(newValue); // ✅ Fix Here
                  }
                },
                items: timeSlots.map((String time) {
                  return DropdownMenuItem<String>(
                    value: time,
                    child: Text(time),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
      ],
    ));
  }
}
