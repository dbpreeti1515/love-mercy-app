import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:card_swiper/card_swiper.dart'; // Importing the card_swiper package
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/app/modules/mySubcriptionScreen/controllers/my_subcription_screen_controller.dart'; // Import controller

class MySubcriptionScreenView extends GetView<MySubcriptionScreenController> {
  const MySubcriptionScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Create a Swiper controller for controlling swipes programmatically
    final SwiperController swiperController = SwiperController();
    Get.put(MySubcriptionScreenController());

    return Scaffold(
      appBar: AppBar(
        title: AppTextNunito(text: 'My Subscriptions', style: AppTextstyle.whitemidlarge),
        backgroundColor: kPrimaryColor,
        toolbarHeight: height / 15,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: SingleChildScrollView(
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
                height: height * 0.46, // Adjust the height as needed
                child: Swiper(
                  controller: swiperController,
                  itemCount: 4,
                  itemWidth: width / 1.6, // Adjust width to show more of the back card
                  layout: SwiperLayout.STACK,
                  scale: 0.9,
                  loop: true,
                  scrollDirection: Axis.horizontal,
                  viewportFraction: 0.75,
                  onIndexChanged: (index) {
                    controller.updateCurrentIndex(index); // Update reactive index
                  },
                  itemBuilder: (BuildContext context, int index) {
                    return Obx(() {
                      // Define subscription plans
                      final plans = [
                        PlanCard(
                          planName: "Monthly Plan",
                          price: "\$5.00",
                          duration: "1 MONTHS",
                          features: [
                            "Send unlimited messages",
                            "View up to 75 profiles",
                            "Standard match preferences",
                            "Video call your matches",
                          ],
                          width: width,
                          height: height,
                          isActive: index == controller.currentIndex.value, // Active card condition
                        ),
                        PlanCard(
                          planName: "Basic Plan",
                          price: "\$15.00",
                          duration: "3 MONTHS",
                          features: [
                            "Send unlimited messages",
                            "View up to 75 profiles",
                            "Standard match preferences",
                            "Video call your matches",
                          ],
                          width: width,
                          height: height,
                          isActive: index == controller.currentIndex.value, // Active card condition
                        ),
                        PlanCard(
                          planName: "Standard Plan",
                          price: "\$25.00",
                          duration: "6 MONTHS",
                          features: [
                            "All features of basic plan",
                            "view upto 150 Profiles",
                            "Advanced match preference",
                            "Priority customer support",
                          ],
                          width: width,
                          height: height,
                          isActive: index == controller.currentIndex.value, // Active card condition
                        ),
                        PlanCard(
                          planName: "Premium Plan",
                          price: "\$50.00",
                          duration: "Yearly",
                          features: [
                            "All features of Standard Plan",
                            "View all premium profiles",
                            "Top priority profile boost",
                            "Early access to new features \n& update",
                          ],
                          width: width,
                          height: height,
                          isActive: index == controller.currentIndex.value, // Active card condition
                        ),
                      ];

                      return plans[index]; // Return the corresponding plan card
                    });
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
