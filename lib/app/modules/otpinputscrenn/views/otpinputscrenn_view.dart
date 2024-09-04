import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/otpinputscrenn_controller.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';

class OtpinputscrennView extends GetView<OtpinputscrennController> {
  const OtpinputscrennView({super.key});

  @override
  Widget build(BuildContext context) {
    // final String userType = Get.arguments['userType'] ?? 'User'; // Get user type
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // backgroundColor:,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: kPrimaryColor),
          onPressed: () => Get.back(),
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              Appimages.background, // Replace with your background image path
              fit: BoxFit.cover, // Makes sure the image covers the entire screen
            ),
          ),

          SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo
                      SizedBox(height: h/10,),
                      Image.asset(
                        Appimages.meshgradient,
                        height: h * 0.3,
                      ),
                      // Title
                      Text(
                        'Reset Your Password',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                      SizedBox(height: 10),
                      // Subtitle
                      Text(
                        'Enter the 4-digit code sent to your phone number to reset your password.',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 30),
                      // OTP Input Fields
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(
                          4,
                              (index) => SizedBox(
                            width: 50,
                            child: TextField(
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 24, color: Colors.purple),
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      // Verify Button
                      ElevatedButton(
                        onPressed: () {
                          // Verification logic goes here
                          // print("Verifying OTP for $userType...");
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryColor,
                          padding: EdgeInsets.symmetric(horizontal: 80, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          'Verify',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ),
                      SizedBox(height: 20),
                      // Resend Code
                      GestureDetector(
                        onTap: () {
                          // Resend code logic goes here
                          // print("Resend Code for $userType");
                        },
                        child: Text(
                          "Didn't you receive any code? Resend a New Code",
                          style: TextStyle(
                            color: Colors.purple,
                            fontSize: 16,
                            decoration: TextDecoration.underline,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
