import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';  // For formatting date
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../utils/AppWidgets.dart';
import 'needWaliController.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../femaleVideoCall/videocall.dart';

class waliRequest extends GetView<waliRequestController> {
  final Map<String, dynamic> imamData;
  final String requestType;

  waliRequest({required this.requestType, required this.imamData});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    Get.put(waliRequestController());

    // Initialize the controller with Imam data
    controller.processAvailabilityData(imamData);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(CupertinoIcons.back, color: Colors.white),
        ),
        title: Text(
          requestType == "Wali" ? "Request a Wali" : "Premarital Consultation",
          style: AppTextstyle.whitemid,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: h / 40),
              Text(
                requestType == "Wali" ? "Request a Wali" : "Premarital Consultation",
                style: AppTextstyle.blackmid17,
              ),
              SizedBox(height: h / 80),
              Text(
                requestType == "Wali"
                    ? "Select the date and time for your call to set up a call with Wali"
                    : "Book Your Premarital Consultation with an Imam",
                style: AppTextstyle.greysmall20,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: h / 40),

              // Toggle calendar visibility and check Imam availability
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: kbuttionColour)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Imam", style: TextStyle(fontSize: 16)),
                    GestureDetector(
                      onTap: () => controller.toggleCalendarVisibility(),
                      child: Text(
                        "Check Availability",
                        style: TextStyle(color: kPrimaryColor, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: h / 60),

              // Calendar Widget - Display only available dates
              Obx(() {
                return controller.isCalendarVisible.value
                    ? ImamCalendarWidget(
                  availableDates: controller.availableDates,
                  onDateSelected: (selectedDate, _) {
                    controller.selectedDate.value = DateFormat('yyyy-MM-dd').format(selectedDate);
                    controller.updateTimeSlotsForSelectedDate();
                  },
                )
                    : Container();
              }),

              // Session Duration Toggle
              Obx(() {
                if (controller.selectedDate.value.isEmpty) return Container();
                return Column(
                  children: [
                    SizedBox(height: h / 40),
                    ToggleButtons(
                      isSelected: controller.isSelected,
                      selectedColor: Colors.white,
                      color: Colors.black,
                      fillColor: kbuttionColour,
                      borderColor: Colors.black12,
                      borderRadius: BorderRadius.circular(10),
                      children: [
                        Container(width: w / 2.4, alignment: Alignment.center, child: Text('30 Mins')),
                        Container(width: w / 2.4, alignment: Alignment.center, child: Text('50 Mins')),
                      ],
                      onPressed: (int index) => controller.updateSessionSelection(index),
                    ),
                    SizedBox(height: h / 40),
                  ],
                );
              }),

              // Time Slots
              Obx(() {
                if (controller.selectedDate.value.isEmpty) return Container();
                final timeSlots = controller.isSelected[0] ? controller.timeSlots30Mins : controller.timeSlots50Mins;
                return Wrap(
                  spacing: 10.0,
                  runSpacing: 10.0,
                  children: timeSlots.map((time) {
                    return GestureDetector(
                      onTap: () => controller.selectedTimeSlot.value = time,
                      child: Obx(() {
                        return Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: controller.selectedTimeSlot.value == time ? kbuttionColour : Colors.white,
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(time, style: TextStyle(fontSize: 14)),
                        );
                      }),
                    );
                  }).toList(),
                );
              }),

              // Subscription Button for Payment
              Obx(() {
                if (controller.selectedTimeSlot.value.isEmpty) return Container();

                // Determine amount based on selected duration
                final amount = controller.isSelected[0] ? 30 : 50;

                return Padding(
                  padding: EdgeInsets.only(top: h / 40),
                  child:CustomButton(
                    text: "Subscribe and Pay \$$amount",
                    onTap: () async {
                      // Call the saveSubscriptionDetails function to save to Firebase
                      await controller.saveSubscriptionDetails(amount, imamData).then((_) {
                        // Show success snackbar after successful subscription
                        // Get.snackbar(
                        //   "Subscription",
                        //   "You have subscribed to this Imam for \$$amount.",
                        //   snackPosition: SnackPosition.BOTTOM,
                        //   backgroundColor: Colors.green,colorText: Colors.white
                        // );
                      }).catchError((e) {
                        // Show error snackbar if there was an issue
                        Get.snackbar(
                          "Error",
                          "Failed to complete subscription. Please try again.",
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.red,colorText: Colors.white
                        );
                      });
                    },
                    height: h / 15,
                    width: w / 2,
                    textStyle: AppTextstyle.whitemid,
                  )
                  // ElevatedButton(
                  //   onPressed: () {
                  //     // Implement payment and subscription functionality here
                  //     Get.snackbar(
                  //       "Subscription",
                  //       "You have subscribed to this Imam for \$$amount.",
                  //       snackPosition: SnackPosition.BOTTOM,
                  //     );
                  //   },
                  //   style: ElevatedButton.styleFrom(
                  //     backgroundColor: kPrimaryColor,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(10),
                  //     ),
                  //     padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                  //   ),
                  //   child: Text(
                  //     "Subscribe and Pay \$$amount",
                  //     style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  //   ),
                  // ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class ImamCalendarWidget extends StatefulWidget {
  final waliRequestController controller = Get.put(waliRequestController());
  final Set<String> availableDates;
  final Function(DateTime, DateTime)? onDateSelected;

  ImamCalendarWidget({required this.availableDates, this.onDateSelected});

  @override
  _ImamCalendarWidgetState createState() => _ImamCalendarWidgetState();
}

class _ImamCalendarWidgetState extends State<ImamCalendarWidget> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return TableCalendar(
      firstDay: DateTime.now(),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: _focusedDay,
      selectedDayPredicate: (day) {
        final selectedDate = widget.controller.selectedDate.value;
        return selectedDate.isNotEmpty && isSameDay(DateTime.parse(selectedDate), day);
      },
      enabledDayPredicate: (day) {
        String formattedDay = DateFormat('yyyy-MM-dd').format(day);
        return widget.availableDates.contains(formattedDay);
      },
      onDaySelected: (selectedDay, focusedDay) {
        setState(() {
          _selectedDay = selectedDay;
          _focusedDay = focusedDay;
        });
        widget.controller.selectedDate.value = DateFormat('yyyy-MM-dd').format(selectedDay);
        if (widget.onDateSelected != null) {
          widget.onDateSelected!(selectedDay, focusedDay);
        }
      },
      calendarStyle: CalendarStyle(
        selectedDecoration: BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
        todayDecoration: BoxDecoration(color: Colors.grey.withOpacity(0.3), shape: BoxShape.circle),
        outsideDaysVisible: false,
      ),
      headerStyle: HeaderStyle(
        formatButtonVisible: false,
        titleCentered: true,
        titleTextStyle: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
      ),
    );
  }
}


class CalendarWidget extends StatelessWidget {
  final waliRequestController controller = Get.put(waliRequestController());

  // Optional callback for day selection
  final Function(DateTime, DateTime)? onDateSelected;

  CalendarWidget({this.onDateSelected, DateTime? selectedDate}); // Add onDateSelected as an optional parameter

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 16), // Optional margin
            padding: EdgeInsets.all(10), // Padding inside the container
            decoration: BoxDecoration(
              color: Colors.white, // Background color of the container
              borderRadius: BorderRadius.circular(10), // Rounded corners
              boxShadow: [
                BoxShadow(
                  color: Colors.black12.withOpacity(0.1), // Shadow color
                  spreadRadius: 5, // How far the shadow spreads
                  blurRadius: 15, // How blurry the shadow is
                  offset: Offset(0, 5), // Offset of the shadow (x, y)
                ),
              ],
            ),
            child: TableCalendar(
              firstDay: DateTime.now(),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: controller.selectedimmamDate.value.isEmpty
                  ? DateTime.now() // Default to today if no date is selected
                  : DateTime.parse(controller.selectedimmamDate.value), // Correct focused day
              calendarFormat: CalendarFormat.month,
              selectedDayPredicate: (day) {
                return controller.selectedimmamDate.value.isEmpty
                    ? false
                    : isSameDay(DateTime.parse(controller.selectedimmamDate.value), day);
              },
              onDaySelected: (selectedDay, focusedDay) {
                // Update the selected date
                controller.selectedimmamDate.value =
                    DateFormat('yyyy-MM-dd').format(selectedDay);

                if (onDateSelected != null) {
                  // If the optional callback is provided, call it
                  onDateSelected!(selectedDay, focusedDay);
                }
              },
              calendarStyle: CalendarStyle(
                selectedDecoration: BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                ),
                todayDecoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                outsideDaysVisible: false,
              ),
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekendStyle: TextStyle(
                  color: Colors.grey,
                ),
              ),
              startingDayOfWeek: StartingDayOfWeek.sunday,
            ),
          ),
        ],
      );
    });
  }
}



// class CustomCalendarWidget extends StatelessWidget {
//   final DateTime? selectedDate;
//   final Function(DateTime, DateTime)? onDateSelected;
//
//   CustomCalendarWidget({
//     this.selectedDate,       // Selected date from the parent widget
//     this.onDateSelected,     // Callback function when a date is selected
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Conditionally display selected date
//         selectedDate != null
//             ? Text(
//           "Selected Date: ${DateFormat('dd MMM yyyy').format(selectedDate!)}",
//           style: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.orange,
//           ),
//         )
//             : const SizedBox.shrink(), // If no date is selected, hide the Text widget
//
//         const SizedBox(height: 16), // Space between the date text and calendar
//
//         Container(
//           margin: const EdgeInsets.symmetric(vertical: 16), // Optional margin
//           padding: const EdgeInsets.all(10), // Padding inside the container
//           decoration: BoxDecoration(
//             color: Colors.white, // Background color of the container
//             borderRadius: BorderRadius.circular(10), // Rounded corners
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black12.withOpacity(0.1), // Shadow color
//                 spreadRadius: 5, // How far the shadow spreads
//                 blurRadius: 15, // How blurry the shadow is
//                 offset: const Offset(0, 5), // Offset of the shadow (x, y)
//               ),
//             ],
//           ),
//           child: TableCalendar(
//             firstDay: DateTime.now(),
//             lastDay: DateTime.utc(2030, 12, 31),
//             focusedDay: selectedDate ?? DateTime.now(), // Focused on selected date or today
//             calendarFormat: CalendarFormat.month,
//             selectedDayPredicate: (day) {
//               return selectedDate != null
//                   ? isSameDay(selectedDate, day)
//                   : false; // Highlight selected day
//             },
//             onDaySelected: (selectedDay, focusedDay) {
//               // Trigger the onDateSelected callback
//               if (onDateSelected != null) {
//                 onDateSelected!(selectedDay, focusedDay);
//               }
//             },
//             calendarStyle: CalendarStyle(
//               selectedDecoration: BoxDecoration(
//                 color: Colors.orange,
//                 shape: BoxShape.circle,
//               ),
//               todayDecoration: BoxDecoration(
//                 color: Colors.grey.withOpacity(0.3),
//                 shape: BoxShape.circle,
//               ),
//               outsideDaysVisible: false,
//             ),
//             headerStyle: const HeaderStyle(
//               formatButtonVisible: false,
//               titleCentered: true,
//               titleTextStyle: TextStyle(
//                 fontSize: 16.0,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             daysOfWeekStyle: const DaysOfWeekStyle(
//               weekendStyle: TextStyle(
//                 color: Colors.grey,
//               ),
//             ),
//             startingDayOfWeek: StartingDayOfWeek.sunday,
//           ),
//         ),
//       ],
//     );
//   }
// }
