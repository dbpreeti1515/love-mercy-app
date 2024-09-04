import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

import '../controllers/get_start_controller.dart';

class GetStartView extends GetView<GetStartController> {
  const GetStartView({super.key});

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white, // Optional: Background color
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              Appimages.background, // Replace with your background image path
              fit: BoxFit.cover, // Makes sure the image covers the entire screen
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo image
                Image.asset(
                  Appimages.meshgradient,
                  height: h * 0.3,
                  width: h * 0.3,
                ),
                Text(
                  'Welcome',
                  style: AppTextstyle.primaryMid,
                ),
                Text(
                  'Choose Your Role',
                  style: AppTextstyle.blacksmall,
                ),
                const SizedBox(height: 20), // Space between text and buttons
                // Buttons for User and Imam
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // User button
                    ElevatedButton(
                      onPressed: () {
                        Get.toNamed('usersigninscreen', arguments: {'userType': 'User'});
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kbuttion, // Button color
                        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        'User',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20), // Space between buttons
                    // Imam button
                    ElevatedButton(
                      onPressed: () {
                        Get.toNamed('usersigninscreen', arguments: {'userType': 'Imam'});
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kbuttion, // Button color
                        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        'Imam',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
