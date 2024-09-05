import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../utils/AppWidgets.dart';
import '../../../utils/appImages.dart';
import '../../../utils/appStyle.dart';
import '../../../utils/applanguage.dart';
import '../controllers/forgotpassword_controller.dart';

class ForgotpasswordView extends GetView<ForgotpasswordController> {
   ForgotpasswordView({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // Form key
  final TextEditingController emailController = TextEditingController(); // email controller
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
          Positioned(top: h/20, left: w/50,
              child: IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Icon(Icons.arrow_back_ios,color: Colors.white,),
              )),
          Form(
            key: _formKey, // Assign the form key
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: h /8),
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
                            style:AppTextstyle.primaryMid
                          ),
                          SizedBox(height: 10),
                          // Subtitle
                          Text(
                            'We will sent a code to your registered email or phone',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30),
                          // Name Field


                          // Email Field
                          CustomTextField(
                            hintText: 'Email Address ',
                            icon: Icons.email,
                            controller: emailController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email address';
                              }
                              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                                return 'Please enter a valid email address';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: h/60),
                          // Contact Number Field
                          AppButtonlarge(
                            text: "Send Code",
                            onPress: () {
                              if (_formKey.currentState!.validate()
                              ) {
                                Get.toNamed('/otpinputscrenn');
                                // Form is valid and terms are accepted, proceed with signup logic
                                print("Form is valid, proceed with signup.");
                              } else {
                                // Show a message to accept terms and conditions
                                print("Please accept the terms and conditions.");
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
      )
    );
  }
}
