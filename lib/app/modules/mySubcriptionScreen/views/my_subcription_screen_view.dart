import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/app/modules/mySubcriptionScreen/controllers/my_subcription_screen_controller.dart';
import 'dart:io'; // Import for platform check

class MySubcriptionScreenView extends GetView<MySubcriptionScreenController> {
  MySubcriptionScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    Get.put(MySubcriptionScreenController());

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: AppTextNunito(
            text: 'My Subscriptions', style: AppTextstyle.whitemidlarge),
        backgroundColor: kPrimaryColor,
        toolbarHeight: height / 15,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Obx(() {
        // Check if loading is true, then show a loading indicator
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Premium Logo
                Center(
                  child: Container(
                    height: height / 4,
                    child: Image.asset(
                      Appimages.meshgradient, // Replace with actual image path
                      height: height / 4,
                      fit: BoxFit.fill, // Adjust image size based on screen height
                    ),
                  ),
                ),

                AppTextNunito(
                  text: 'Upgrade to Premium',
                  style: AppTextstyle.primaryMid,
                ),
                const SizedBox(height: 5),
                AppTextNunito(
                  text: 'Unlock exclusive features and enhance your experience!',
                  textAlign: TextAlign.center,
                  style: AppTextstyle.blackmid17,
                ),
                const SizedBox(height: 30),

                // Swiper with custom navigation arrows
                SizedBox(
                  height: height * 0.46,
                  child: Swiper(
                    controller: SwiperController(),
                    itemCount: 4,
                    itemWidth: width / 1.6,
                    layout: SwiperLayout.STACK,
                    scale: 0.9,
                    loop: true,
                    scrollDirection: Axis.horizontal,
                    viewportFraction: 0.75,
                    onIndexChanged: (index) {
                      controller.updateCurrentIndex(index);
                    },
                    itemBuilder: (BuildContext context, int index) {
                      final plans = [
                        PlanCard(
                          planName: "Monthly Plan",
                          price: "\$5.00",
                          duration: "1 MONTH",
                          ontap: () {
                            if (Platform.isIOS) {
                              controller.handleIOSPayment('5', 'Monthly Plan', '1 MONTH');
                            } else {
                              controller.handleAndroidPayment('5', 'Monthly Plan', '1 MONTH');
                            }
                          },
                          features: [
                            "View all premium profiles",
                            "Standard match preferences",
                            "Video call your matches",
                          ],
                          width: width,
                          height: height,
                          isActive: index == controller.currentIndex.value,
                        ),
                        PlanCard(
                          planName: "Basic Plan",
                          price: "\$15.00",
                          duration: "3 MONTHS",
                          ontap: () {
                            if (Platform.isIOS) {
                              controller.handleIOSPayment('15', 'Basic Plan', '3 MONTHS');
                            } else {
                              controller.handleAndroidPayment('15', 'Basic Plan', '3 MONTHS');
                            }
                          },
                          features: [
                            "View all premium profiles",
                            "Standard match preferences",
                            "Priority customer support",
                          ],
                          width: width,
                          height: height,
                          isActive: index == controller.currentIndex.value,
                        ),
                        PlanCard(
                          planName: "Standard Plan",
                          price: "\$25.00",
                          duration: "6 MONTHS",
                          ontap: () {
                            if (Platform.isIOS) {
                              controller.handleIOSPayment('25', 'Standard Plan', '6 MONTHS');
                            } else {
                              controller.handleAndroidPayment('25', 'Standard Plan', '6 MONTHS');
                            }
                          },
                          features: [
                            "View all premium profiles",
                            "All features of basic plan",
                            "Advanced match preference",
                            "Priority customer support",
                          ],
                          width: width,
                          height: height,
                          isActive: index == controller.currentIndex.value,
                        ),
                        PlanCard(
                          planName: "Premium Plan",
                          price: "\$50.00",
                          duration: "Yearly",
                          ontap: () {
                            if (Platform.isIOS) {
                              controller.handleIOSPayment('50', 'Premium Plan', 'Yearly');
                            } else {
                              controller.handleAndroidPayment('50', 'Premium Plan', 'Yearly');
                            }
                          },
                          features: [
                            "View all premium profiles",
                            "All features of Standard Plan",
                            "Top priority profile boost",
                            "Early access to new features",
                          ],
                          width: width,
                          height: height,
                          isActive: index == controller.currentIndex.value,
                        ),
                      ];

                      return plans[index];
                    },
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      }),
    );
  }
}

