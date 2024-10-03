import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

import '../../../utils/AppWidgets.dart';
import '../../../utils/appImages.dart';
import '../Addavailability/imaamAvailabilitySlotScreen.dart';
import '../EditSlot/editSlotScreen.dart';
import 'immamHomeController.dart';

class ImmamHomeScreen extends GetView<ImmamHomeController> {
  final ImmamHomeController controller = Get.put(ImmamHomeController());
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          toolbarHeight: h / 8,
          automaticallyImplyLeading: false,
          backgroundColor: kPrimaryColor, // Customize your theme color
          title: Row(
            children: [
              CircleAvatar(
                radius: h * 0.05,
                backgroundImage: AssetImage(
                    Appimages.ImammProfile), // Replace with actual image path
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Imam Ahmed Ali',
                    style: AppTextstyle.whitelarge,
                  ),
                  Text(
                    'London, UK',
                    style: AppTextstyle.whitesmallmid,
                  ),
                ],
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child:
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(height: h * 0.02),
                // Upcoming Appointments Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Upcoming Appointments',
                        style: AppTextstyle.primarysmall),
                    TextButton(
                      onPressed: () {
                        // Handle "View All" action
                      },
                      child: Text('View All',
                          style: AppTextstyle.greysmallunderline),
                    ),
                  ],
                ),
                // Appointment Cards
                Obx(() {
                  return ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.scheduledCalls.length,
                    itemBuilder: (context, index) {
                      var call = controller.scheduledCalls[index];
          
                      return ScheduledCallCard(
                        initial: call['initial'] as String,
                        name: call['name'] as String,
                        role: call['role'] as String,
                        date: call['date'] as String,
                        time: call['time'] as String,
                        participants: call['participants'] as List<dynamic>,
                        onStartCall: () {
                          // Handle start call action
                        },
                        onCancelCall: () {
                          // Handle cancel call action
                        },
                      );
                    },
                  );
                }),
                    SizedBox(height: h * 0.01),
                    // Upcoming Appointments Title
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('My Availability',
                            style: AppTextstyle.primarysmall),
                        TextButton(
                          onPressed: () {
                            // Handle "View All" action
                          },
                          child: Text('View All',
                              style: AppTextstyle.greysmallunderline),
                        ),
                      ],
                    
                    ),
                    Container(padding: EdgeInsets.all(10),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Pre-Marital Consultation",style: AppTextstyle.blackmid,textAlign: TextAlign.start,),

                          AvailabilityScheduleCard(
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
                            ],
                            onEditTap: () {
                              print('Edit Availability');
                              Get.to(editSlotScreen());

                            },
                            onViewAllTap: () {
                              Get.to(ImaamAvailabilityScreen());

                              print('View All Availability');
                            },
                          ),
                        ],
                      ),
                    ),
                    Divider(thickness: 1, color: Colors.grey.shade300),
                    Container(padding: EdgeInsets.all(10),
                      child: AvailabilityScheduleCard(
                        // Heading: "Pre-Marital Consulations",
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
                        ],
                        onEditTap: () {
                          print('Edit Availability');
                          Get.to(editSlotScreen());

                        },
                        onViewAllTap: () {
                          Get.to(ImaamAvailabilityScreen());
                          print('View All Availability');
                        },
                      ),
                    ),
                    Divider(thickness: 1, color: Colors.grey.shade300),


                   WaliScheduleCard(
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
                        print('Edit tapped');
                        Get.to(editSlotScreen());

                      },
                      onViewAllTap: () {
                        Get.to(ImaamAvailabilityScreen());

                        print('View All tapped');
                      },
                    ),
                    SizedBox(height: h/50,),
                    InkWell(onTap: (){
                      Get.to(ImaamAvailabilityScreen());
                    },
                      child: Center(
                        child: Container(
                          height: h/18,
                          width: w/1.1,
                          decoration: BoxDecoration(
                            color: kPrimaryColor,
                            borderRadius: BorderRadius.circular(10),

                          ),
                          child: Center(child: AppTextNunito(text: "Edit Slots",style: AppTextstyle.whitelarge,)),
                        ),
                      ),
                    ),
                    SizedBox(height: h/10,),






                  ],
                  ),
              ),
        ));
  }
}
