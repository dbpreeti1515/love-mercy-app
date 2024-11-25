import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/app/modules/mySubcriptionScreen/controllers/my_subcription_screen_controller.dart';
import 'package:intl/intl.dart';

import '../../../utils/AppImages.dart';
import 'my_subcription_screen_view.dart';

class MyPlanView extends GetView<MySubcriptionScreenController> {
  MyPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(MySubcriptionScreenController());
    controller.fetchUserSubscription();
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(centerTitle: false,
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
      body: SingleChildScrollView(
        child: Obx(() {
          if (controller.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          }
        
          final userSubscription = controller.userSubscription.value;
          String currentPlan = userSubscription['plan'] ?? 'No Plan';
          List<String> features = controller.getFeaturesForPlan(currentPlan);
        
          if (userSubscription.isEmpty) {
            // No subscription
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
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
                    text: 'No Active Subscription',
                    style: AppTextstyle.blackmid17,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      // Navigate to subscription plans screen
                      Get.to(MySubcriptionScreenView());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryColor,
                      padding: const EdgeInsets.symmetric(
                          vertical: 15.0, horizontal: 30.0),
                    ),
                    child: const Text(
                      'Subscribe Now',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
            );
          }
        
          // Active subscription
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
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
                // App Header
                AppTextNunito(
                  text: 'Your active plan:',
                  style: AppTextstyle.blackmid17,
                ),
                const SizedBox(height: 10),
        
        
                // Subscription Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFFDE8E4), // Light pinkish start color
                        Color(0xFFF5C3CC), // Soft pinkish color
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Plan Name
                      Text(
                        '${userSubscription['plan'] ?? ''}',
                        style: AppTextstyle.primary,
                      ),
                      const SizedBox(height: 10),
        
                      // Price
                      Text(
                        '\$${userSubscription['price'] ?? ''}',
                        style: TextStyle(
                          color: Color(0xFF9C3068),
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
        
                      // Duration
                      Text(
                        '${userSubscription['duration'] ?? ''}',
                        style: AppTextstyle.greybold20,
                      ),
                      const SizedBox(height: 10),
        
                      // Expiry Date
                      Text(
                        'Expires on: ${_formatExpiryDate(userSubscription['expiry_date'])}',
                        style: AppTextstyle.blackmid17,
                      ),

                      const SizedBox(height: 20),
        
                      // Features List
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: features.map((feature) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  color: kPrimaryColor,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    feature,
                                    style: AppTextstyle.blacksmall12,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
        
                const SizedBox(height: 20),
        
                // Upgrade Button
                ElevatedButton(
                  onPressed: () {
                    // Navigate to upgrade plans screen
                    Get.to(MySubcriptionScreenView());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    padding: const EdgeInsets.symmetric(
                        vertical: 15.0, horizontal: 30.0),
                  ),
                  child: const Text(
                    'Upgrade Your Plan',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
  String _formatExpiryDate(dynamic expiryDate) {
    if (expiryDate == null) return 'N/A';

    if (expiryDate is Timestamp) {
      // If it's a Timestamp, convert it to DateTime and format
      DateTime date = expiryDate.toDate();
      return _formatDate(date);
    } else if (expiryDate is String) {
      // If it's a String, try to parse it as DateTime
      try {
        DateTime date = DateTime.parse(expiryDate);
        return _formatDate(date);
      } catch (e) {
        return 'Invalid Date';
      }
    } else {
      return 'Invalid Date';
    }
  }

  String _formatDate(DateTime date) {
    // Format the DateTime object to only show the date (e.g., "2024-12-27")
    return DateFormat('yyyy-MM-dd').format(date);
  }

}
