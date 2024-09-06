import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/AppWidgets.dart';
import '../../../utils/appImages.dart';
import '../../../utils/appStyle.dart';
import '../../../utils/applanguage.dart';
import '../controllers/reset_password_screen_controller.dart';

class ResetPasswordScreenView extends GetView<ResetPasswordScreenController> {
  ResetPasswordScreenView({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // Form key
  final TextEditingController newpasswordController = TextEditingController(); // New password controller
  final TextEditingController confirmpasswordController = TextEditingController(); // Confirm password controller


  @override
  Widget build(BuildContext context) {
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
                SizedBox(height: h / 20),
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
                            'Reset Your Password',
                            style: AppTextstyle.primaryMid,
                            ),

                          SizedBox(height: 10),
                          // Subtitle
                          Text(
                            'Create a New Password For your Account',
                            style: AppTextstyle.blacksmall,
                          ),
                          SizedBox(height: 30),

                          // New Password Field
                          CustomTextField(
                            hintText: 'New Password',
                            icon: Icons.lock,
                            obscureText: true,
                            controller: newpasswordController,
                            validator: (value) {
                              return validatePassword(value);
                            },
                          ),

                          SizedBox(height: h / 40),

                          // Confirm Password Field
                          CustomTextField(
                            hintText: 'Confirm Password',
                            icon: Icons.lock,
                            obscureText: true,
                            controller: confirmpasswordController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please confirm your password';
                              }
                              if (value != newpasswordController.text) {
                                return 'Passwords do not match';
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: h / 10),

                          // Submit Button
                          AppButtonlarge(
                            text: AppLanguage.submitbuttion[AppLanguage.language],
                            onPress: () {
                              if (_formKey.currentState!.validate()) {
                                // Form is valid, proceed with the reset password logic
                                print("Form is valid, proceed with password reset.");
                              } else {
                                // Show a message to the user that the form is invalid
                                print("Please ensure the form is filled out correctly.");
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
