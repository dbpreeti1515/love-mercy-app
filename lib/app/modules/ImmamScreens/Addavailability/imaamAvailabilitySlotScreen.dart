import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/ImmamScreens/Addavailability/immamAvailabilitySlotController.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

import '../../../utils/AppWidgets.dart';
import '../EditSlot/editSlotScreen.dart';

class ImaamAvailabilityScreen extends GetView<ImmamAvailabiltyController> {
  final ImmamAvailabiltyController controller = Get.put(ImmamAvailabiltyController());
  final List<String> sessionOptions = ['30 Minute Session', '60 Minute Session', 'Wali Consultation'];

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("My Availability", style: AppTextstyle.whitemidlarge),
        backgroundColor: kPrimaryColor,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: h / 30),
            Center(
              child: CustomButton(
                text: "Add Availability",
                onTap: () {
                  // Add your navigation logic here
                },
                height: h / 15,
                width: w / 1.1,
                textStyle: AppTextstyle.whitelarge,
              ),
            ),
            SizedBox(height: h / 60),
            // Session Dropdown with Controller
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Select Session:",
                  style: AppTextstyle.black17normal,
                ),
                SizedBox(width: w / 20),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.0),
                    border: Border.all(color: Colors.grey),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12, // Subtle shadow color
                        blurRadius: 6.0, // Softness of the shadow
                        offset: Offset(0, 2), // Slight offset to make it look realistic
                      ),
                    ],
                  ),
                  child: DropdownButtonHideUnderline(
                    child: Obx(() => DropdownButton<String>(
                      value: controller.selectedSession.value, // Use controller's value
                      icon: Icon(Icons.arrow_drop_down, color: Colors.black), // Customize arrow icon color
                      iconSize: 24, // Adjust size of the dropdown arrow
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          controller.updateSelectedSession(newValue); // Update using controller method
                        }
                      },
                      items: sessionOptions.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value, style: TextStyle(color: Colors.black)), // Ensure text color is visible
                        );
                      }).toList(),
                    )),
                  ),
                ),
              ],
            ),
            Obx(() {
              // Show 30-Minute Sessions
              if (controller.selectedSession.value == '30 Minute Session') {
                return Container(
                  padding: EdgeInsets.all(10),
                  child: AvailabilityScheduleCard(
                    sessionType: 'Pre-Marital Consultations',
                    sessionSubType: '30-Minute Sessions',
                    availableDates: [
                      {
                        'date': '08/24/2024, Monday',
                        'times': ['10:00 AM EST', '11:00 AM EST', '12:00 PM EST'],
                      },
                      {
                        'date': '09/24/2024, Tuesday',
                        'times': ['10:00 AM EST', '11:00 AM EST', '12:00 PM EST'],
                      },
                      {
                        'date': '08/24/2024, Monday',
                        'times': ['10:00 AM EST', '11:00 AM EST', '12:00 PM EST'],
                      },
                      {
                        'date': '09/24/2024, Tuesday',
                        'times': ['10:00 AM EST', '11:00 AM EST', '12:00 PM EST'],
                      },
                    ],
                    onEditTap: () {
                      Get.to(editSlotScreen());
                      print('Edit Availability');
                    },
                    // onViewAllTap: () {
                    //   print('View All Availability');
                    // },
                  ),
                );
              }

              // Show 60-Minute Sessions
              if (controller.selectedSession.value == '60 Minute Session') {
                return Container(
                  padding: EdgeInsets.all(10),
                  child: AvailabilityScheduleCard(
                    sessionType: 'Pre-Marital Consultations',
                    sessionSubType: '60-Minute Sessions',
                    availableDates: [
                      {
                        'date': '08/24/2024, Monday',
                        'times': ['10:00 AM EST', '11:00 AM EST', '12:00 PM EST'],
                      },
                      {
                        'date': '09/24/2024, Tuesday',
                        'times': ['10:00 AM EST', '11:00 AM EST', '12:00 PM EST'],
                      },
                      {
                        'date': '08/24/2024, Monday',
                        'times': ['10:00 AM EST', '11:00 AM EST', '12:00 PM EST'],
                      },
                      {
                        'date': '09/24/2024, Tuesday',
                        'times': ['10:00 AM EST', '11:00 AM EST', '12:00 PM EST'],
                      },
                    ],
                    onEditTap: () {
                      Get.to(editSlotScreen());

                      print('Edit Availability');
                    },
                    // onViewAllTap: () {
                    //   print('View All Availability');
                    // },
                  ),
                );
              }

              // Show Wali Consultations
              if (controller.selectedSession.value == 'Wali Consultation') {
                return WaliScheduleCard(
                  sessionType: 'Wali Consultations',
                  sessionSubType: 'Wali Consultations',
                  availableDates: [
                    {
                      'date': '08/24/2024, Monday',
                      'times': ['01:00 PM - 03:00 PM EST', '08:00 PM - 10:00 PM EST']
                    },
                    {
                      'date': '09/24/2024, Tuesday',
                      'times': ['01:00 PM - 03:00 PM EST', '08:00 PM - 10:00 PM EST']
                    }
                  ],
                  onEditTap: () {
                    Get.to(editSlotScreen());

                    print('Edit tapped');
                  },
                  // onViewAllTap: () {
                  //   print('View All tapped');
                  // },
                );
              }

              // Default fallback (empty container if no selection is made)
              return SizedBox.shrink();
            }),
          ],
        ),
      ),
    );
  }
}
