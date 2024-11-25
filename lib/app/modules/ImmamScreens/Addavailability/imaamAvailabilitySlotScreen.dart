import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/ImmamScreens/Addavailability/addAvailabilityScreen.dart';
import 'package:inloveandmercy/app/modules/ImmamScreens/Addavailability/immamAvailabilitySlotController.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:intl/intl.dart';

import '../../../utils/AppWidgets.dart';
import '../EditSlot/editSlotScreen.dart';
import '../HomeScreen/immamHomeController.dart';

class ImaamAvailabilityScreen extends StatelessWidget {
  final ImmamHomeController homeController = Get.find<ImmamHomeController>();
  final List<String> sessionOptions = ['30 Minute Session', '50 Minute Session', 'Wali Consultation'];

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(centerTitle: true,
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
                  Get.to(AddAvailabilityScreen());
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
                Text("Select Session:", style: AppTextstyle.black17normal),
                SizedBox(width: w / 20),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.0),
                    border: Border.all(color: Colors.grey),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6.0,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: DropdownButtonHideUnderline(
                    child: Obx(() => DropdownButton<String>(
                      value: homeController.selectedSession.value,
                      icon: Icon(Icons.arrow_drop_down, color: Colors.black),
                      iconSize: 24,
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          homeController.updateSelectedSession(newValue);
                        }
                      },
                      items: sessionOptions.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value, style: TextStyle(color: Colors.black)),
                        );
                      }).toList(),
                    )),
                  ),
                ),
              ],
            ),

            Obx(() {
              // Display different availability data based on selected session
              if (homeController.selectedSession.value == '30 Minute Session') {
                return _buildAvailabilityCard(
                  'Pre-Marital Consultations',
                  '30-Minute Sessions',
                  homeController.thirtyMinConsultations, // Only 30-minute sessions
                );
              }
              if (homeController.selectedSession.value == '50 Minute Session') {
                return _buildAvailabilityCard(
                  'Pre-Marital Consultations',
                  '50-Minute Sessions',
                  homeController.fiftyMinConsultations, // Only 50-minute sessions
                );
              }
              if (homeController.selectedSession.value == 'Wali Consultation') {
                return _buildAvailabilityCard(
                  'Wali Consultations',
                  'Wali Consultation',
                  homeController.waliConsultations, // Only Wali consultations
                );
              }
              return SizedBox.shrink();
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailabilityCard(String sessionType, String sessionSubType, List<Map<String, dynamic>> availabilityData) {
    // Transform the availability data into the required format
    List<Map<String, dynamic>> availableDates = [];
    Map<String, List<String>> datesMap = {};

    for (var slot in availabilityData) {
      DateTime dateTime = (slot['dateTime'] as Timestamp).toDate();
      String date = DateFormat('MM/dd/yyyy, EEEE').format(dateTime);
      String time = DateFormat('hh:mm a').format(dateTime);

      if (datesMap.containsKey(date)) {
        datesMap[date]!.add(time);
      } else {
        datesMap[date] = [time];
      }
    }

    availableDates = datesMap.entries
        .map((entry) => {'date': entry.key, 'times': entry.value})
        .toList();

    return Container(
      padding: EdgeInsets.all(10),
      child: AvailabilityScheduleCard(
        sessionType: sessionType,
        sessionSubType: sessionSubType,
        availableDates: availableDates,
        onEditTap: () {
          Get.to(editSlotScreen());
        },
      ),
    );
  }
}
