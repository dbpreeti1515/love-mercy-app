import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';  // For formatting date
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../utils/AppWidgets.dart';
import 'needWaliController.dart';

class waliRequest extends GetView<waliRequestController> {
  final waliRequestController controller = Get.put(waliRequestController());
  final String requestType; // Add a parameter to accept the request type

  waliRequest({required this.requestType}); // Constructor to accept requestType

  String selectedDate = "";
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    // TextEditingController to manage email input
    final TextEditingController emailController = TextEditingController();


    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(CupertinoIcons.back, color: Colors.white),
        ),
        title: Text(requestType =="Wali"?
          "Request a Wali":"Premarital Consultation",
          style: AppTextstyle.whitemid,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: h / 40),
              Text(requestType =="Wali"?
                "Request a Wali":"Premarital Consultation",
                style: AppTextstyle.blackmid17,
              ),
              SizedBox(height: h / 80),
              Text(requestType =="Wali"?
                "Select the date and time for your call to set up a call with Wali":"Book Your Premarital Consultation with an Immam",
                style: AppTextstyle.greysmall20,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: h / 40),

              // Email Input Field with "+" button in suffix and email validation
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.person),
                        hintText: "Enter Email",
                        suffixIcon: IconButton(
                          icon: Icon(Icons.add, color: kPrimaryColor),
                          onPressed: () {
                            if (_isValidEmail(emailController.text)) {
                              // Call the controller method to add email
                              controller.addEmail(emailController.text);
                              emailController.clear(); // Clear the input after adding
                            } else {
                              Get.snackbar(
                                "Invalid Email",
                                "Please enter a valid email address",
                                backgroundColor: Colors.red,
                                colorText: Colors.white,
                              );
                            }
                          },
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: kbuttionColour),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: kbuttionColour, width: 2),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: h / 80),

              // List of Added Emails
              Obx(() => Wrap(
                alignment: WrapAlignment.start, // Align the children to the left side
                spacing: 10.0, // Space between containers
                runSpacing: 10.0, // Space between rows
                children: controller.emails
                    .map((email) => Container(
                  height: h/22,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.orange),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min, // Take only the space needed for content
                    children: [
                      Text(
                        email,
                        style: TextStyle(fontSize: 12),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: Colors.red, size: 12),
                        onPressed: () {
                          controller.removeEmail(email); // Remove the email
                        },
                      ),
                    ],
                  ),
                ))
                    .toList(),
              )),


              // Date Picker
              Obx(() => CustomTextFormField(
                PrefixIcon: Icons.calendar_month,
                hintText: controller.selectedDate.value.isEmpty
                    ? "Select Date"
                    : controller.selectedDate.value, // Reactively updates hintText
                readOnly: true, // Disable typing
                onTap: () {
                  _selectDate(context); // Open the date picker
                },
              )),

              // GestureDetector(
              //   onTap: () {
              //   },
              //   child: Container(
              //     padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(10),
              //
              //       border: Border(
              //         bottom: BorderSide(
              //           color: kbuttionColour, // Your desired color
              //           width: 1, // Border thickness
              //         ),
              //
              //     ),),
              //     child: Row(
              //       children: [
              //         Icon(Icons.calendar_today, color: kbuttionColour),
              //         SizedBox(width: 10),
              //         Obx(
              //               () => Text(
              //             controller.selectedDate.value.isEmpty
              //                 ? "Select Date"
              //                 : controller.selectedDate.value,
              //             style: TextStyle(color: Colors.black, fontSize: 16),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              SizedBox(height: h / 40),

              // Dropdown for selecting Imam
              // Check Imam Availability
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  border: Border(bottom:BorderSide(color: kbuttionColour)
                      ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Imam", style: TextStyle(fontSize: 16)),
                    GestureDetector(
                      onTap: () {
                        controller.toggleCalendarVisibility(); // Toggle calendar visibility
                      },
                      child: Text(
                        "Check Availability",
                        style: TextStyle(color: kPrimaryColor, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),

              // Calendar Widget - Visible only on tap
              Obx(() => controller.isCalendarVisible.value
                  ? CalendarWidget() // Show the calendar only when the flag is true
                  : Container()),

              // Time Slots will show after a date is selected
              Obx(() => controller.selectedimmamDate.value.isNotEmpty
                  ? Column(
                children: [
                  SizedBox(height: h / 40),
                  // Session Duration Toggle
                  Container(
                    height: h / 25,
                    child: ToggleButtons(
                      isSelected: controller.isSelected,
                      selectedColor: Colors.white,
                      color: Colors.black,
                      fillColor: kbuttionColour,
                      borderColor: Colors.black12,
                      borderRadius: BorderRadius.circular(10),
                      renderBorder: true,
                      children: [
                        Container(
                          width: w / 2.4,
                          alignment: Alignment.center,
                          child: Text('30 Mins'),
                        ),
                        Container(
                          width: w / 2.4,
                          alignment: Alignment.center,
                          child: Text('50 Mins'),
                        ),
                      ],
                      onPressed: (int index) {
                        controller.updateSessionSelection(index);
                      },
                    ),
                  ),
                  SizedBox(height: h / 40),

                  // Time Slots
                  Wrap(
                    spacing: 10.0,
                    runSpacing: 10.0,
                    children: (controller.isSelected[0]
                        ? controller.timeSlots30Mins
                        : controller.timeSlots50Mins)
                        .map((time) {
                      return GestureDetector(
                        onTap: () {
                          controller.selectedTimeSlot.value = time;
                        },
                        child: Obx(() => Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: controller.selectedTimeSlot.value == time
                                ? kbuttionColour
                                : Colors.white,
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(time, style: TextStyle(fontSize: 14)),
                        )),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: h / 40),
                ],
              )
                  : Container()),

              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(height: h/20,
                  width: w/2.5,
                  decoration: BoxDecoration(
                      // color: kPrimaryColor,

                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: kPrimaryColor)
                  ),

                  child: Center(child: Text("Cancel",style: AppTextstyle.primaryMid,))),
                  GestureDetector(onTap: (){
                    _showRequestSentDialog(context);
                  },
                    child: Container(height: h/20,
                        width: w/2.5,
                        decoration: BoxDecoration(
                          color: kPrimaryColor,

                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: kPrimaryColor)
                    ),

                        child: Center(child: Text("Request a Call",style: AppTextstyle.whitemid,))),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Function to validate email format
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    return emailRegex.hasMatch(email);
  }

  // Function to select date
  _selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('MM / dd / yyyy').format(pickedDate);
      controller.selectedDate.value = formattedDate;
    }
  }
  _selectImmaDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('MM / dd / yyyy').format(pickedDate);
      controller.selectedimmamDate.value = formattedDate;
    }
  }
  void _showRequestSentDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20), // Rounded corners
          ),
          contentPadding: EdgeInsets.all(20), // Padding inside the dialog
          content: Column(
            mainAxisSize: MainAxisSize.min, // Ensures the dialog fits the content
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Request Sent!",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Your request for a Wali service has been successfully sent. The Imam will review your request and get back to you shortly.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 15),
              Text(
                "Thank you for reaching out. 😊",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text(
                "OK",
                style: TextStyle(color: kPrimaryColor),
              ),
            ),
          ],
        );
      },
    );
  }

}
class CalendarWidget extends StatelessWidget {
  final waliRequestController controller = Get.put(waliRequestController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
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
        // Check if selectedimmamDate is empty; if so, use DateTime.now()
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
          controller.selectedimmamDate.value =
              DateFormat('yyyy-MM-dd').format(selectedDay); // Update selected Imam date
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
    ));
  }
}
