import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';

import '../controllers/get_start_controller.dart';

class GetStartView extends GetView<GetStartController> {
  const GetStartView({super.key});

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white, // Optional: Background color
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo image
            // SvgPicture.asset(
            //   Appimages.meshgradient, // Update with your logo path
            //   height: h * 0.3,
            //   width: h * 0.3,
            // ),
            Image.asset(Appimages.meshgradient,  height: h * 0.3,
            width: h * 0.3,),
            const SizedBox(height: 20), // Space between logo and text
            // Register as text
            const Text(
              'Register As :',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 20), // Space between text and buttons
            // Buttons for User and Imam
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // User button
                ElevatedButton(
                  onPressed: () {
                    Get.toNamed('user-signup-screen');
                  },
                  style: ElevatedButton.styleFrom(

                    backgroundColor: kbuttion, // Button color
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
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
                                    },
                  style: ElevatedButton.styleFrom(
                    // primary: Colors.purple, // Button color
                    backgroundColor: kbuttion,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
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
    );
  }
}
