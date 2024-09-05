import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/AppWidgets.dart';
import '../controllers/otpinputscrenn_controller.dart';
import 'package:inloveandmercy/app/utils/appColour.dart'; // Make sure kPrimaryColor is imported here
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';

class OtpinputscrennView extends GetView<OtpinputscrennController> {
  OtpinputscrennView({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // Form key

  @override
  Widget build(BuildContext context) {
    final OtpinputscrennController controller = Get.put(OtpinputscrennController()); // Initialize controller

    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              Appimages.background, // Replace with your background image path
              fit: BoxFit.cover, // Makes sure the image covers the entire screen
            ),
          ),
          Positioned(
            top: h / 20,
            left: w / 50,
            child: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(Icons.arrow_back_ios, color: Colors.white),
            ),
          ),
          Form(
            key: _formKey, // Assign the form key
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: h / 8),
                // Logo
                Image.asset(
                  Appimages.meshgradient,
                  height: h * 0.25,
                ),
                // Title
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Text(
                            'Enter Your Code',
                            style: AppTextstyle.primaryMid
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
                                  controller: controller.otpControllers[index],
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  maxLength: 1,
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: kPrimaryColor, // Text color
                                  ),
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kPrimaryColor), // Border color
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: kPrimaryColor), // Border when not focused
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: kPrimaryColor, width: 2.0), // Border when focused
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    counterText: '', // Hide character count
                                  ),
                                  onChanged: (value) {
                                    if (value.length == 1 && index < 3) {
                                      FocusScope.of(context).nextFocus(); // Move to next field
                                    } else if (value.isEmpty && index > 0) {
                                      FocusScope.of(context).previousFocus(); // Move to previous field
                                    }
                                    controller.setOtpValue(index, value); // Save input in controller
                                  },
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: h / 60),
                          Text(
                            'Didnt receive the code?',
                            style: TextStyle(color: kgreyTextColor), // Button text color
                          ),

                          // Resend Code and Timer
                          Obx(() {
                            return controller.resendCodeTime.value == 0
                                ? TextButton(
                              onPressed: () {
                                controller.restartTimer(); // Restart timer on button press
                              },
                              child: Text(
                                'Resend Code',
                                style: TextStyle(color: kPrimaryColor), // Button text color
                              ),
                            )
                                : Text(
                              'Resend code in ${controller.resendCodeTime.value} seconds',
                              style: TextStyle(color: Colors.grey),
                            );
                          }),
                          SizedBox(height: h / 60),
                          // Submit Button
                          AppButtonlarge(
                            text: "Verify",
                            onPress: () {
                              if (_formKey.currentState!.validate()) {
                                // Collect OTP inputs
                                String otp = controller.otpControllers.map((controller) => controller.text).join();
                                controller.verifyOtp(otp); // Use the controller to verify OTP
                                Get.toNamed('/reset-password-screen');

                                // /reset-password-screen
                              } else {
                                print("Please enter the OTP correctly.");
                              }
                            },
                            style: AppTextstyle.whitemid,
                          ),
                        ],
                      ),
                    ),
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
