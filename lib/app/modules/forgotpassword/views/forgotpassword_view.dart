import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import Firebase Auth

import '../../../utils/AppWidgets.dart';
import '../../../utils/appImages.dart';
import '../../../utils/appStyle.dart';

class ForgotpasswordView extends StatelessWidget {
  ForgotpasswordView({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // Form key
  final TextEditingController emailController =
  TextEditingController(); // Email controller
  final RxBool _isProcessing = false.obs; // To prevent repeated actions

  // Function to check if the email exists in Firebase


  // Function to send password reset email
  Future<void> _sendPasswordResetEmail(BuildContext context) async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter your email address.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      // Send password reset email using Firebase Auth
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      Get.snackbar(
        "Success",
        "A password reset email has been sent to $email.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      // Handle Firebase error messages
      if (e.toString().contains('user-not-found')) {
        Get.snackbar(
          "Error",
          "No account found with this email address.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } else if (e.toString().contains('invalid-email')) {
        Get.snackbar(
          "Error",
          "Invalid email address. Please enter a valid email.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Error",
          "An unexpected error occurred. Please try again.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              Appimages.background, // Replace with your background image path
              fit: BoxFit.cover, // Ensures the image covers the entire screen
            ),
          ),
          // Back Button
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
          // Main Content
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
                            'Forgot Password',
                            style: AppTextstyle.primaryMid,
                          ),
                          SizedBox(height: 10),
                          // Subtitle
                          Text(
                            'We will send a password reset link to your registered email address.',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30),
                          // Email Field
                          CustomTextField(
                            hintText: 'Email Address',
                            icon: Icons.email,
                            controller: emailController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email address';
                              }
                              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                                  .hasMatch(value)) {
                                return 'Please enter a valid email address';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: h / 60),
                          // Send Code Button
                          Obx(() => AppButtonlarge(
                            text: _isProcessing.value
                                ? "Processing..."
                                : "Send Code",
                            onPress: () {
                              if (!_isProcessing.value &&
                                  _formKey.currentState!.validate()) {
                                _sendPasswordResetEmail(context);
                              } else if (!_isProcessing.value) {
                                Get.snackbar(
                                  "Error",
                                  "Please enter a valid email address.",
                                  backgroundColor: Colors.red,
                                  colorText: Colors.white,
                                );
                              }
                            },
                            style: AppTextstyle.whitemid,
                            disabled: _isProcessing.value,
                          )),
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
