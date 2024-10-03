import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/ImmamScreens/ProfileCreation/ImmamProfileCreation.dart';
import 'package:inloveandmercy/app/modules/forgotpassword/views/forgotpassword_view.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';

import '../../../utils/AppWidgets.dart';
import '../../../utils/appImages.dart';
import '../../../utils/appStyle.dart';
import '../../../utils/applanguage.dart';
import '../../PrivacyPolicy/views/privacy_policy_view.dart';
import '../../otpinputscrenn/views/otpinputscrenn_view.dart';
import '../../profileCreationScreen/views/profile_creation_screen_view.dart';
import '../controllers/usersigninscreen_controller.dart';

class UsersigninscreenView extends GetView<UsersigninscreenController> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // Form key
  final TextEditingController emailController = TextEditingController(); // email controller
  final TextEditingController passwordController = TextEditingController(); // password controller
  final String userType = (Get.arguments != null && Get.arguments['userType'] != null)
      ? Get.arguments['userType']
      : 'User'; // Default to 'User' if null

  UsersigninscreenView({super.key});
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
                            'Sign In',
                            style: AppTextstyle.primaryMid
                          ),
                          SizedBox(height: 10),
                          // Subtitle
                          Text(
                            'Hello there! Login to continue',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30),
                          // Name Field


                          // Email Field
                          CustomTextField(
                            hintText: 'Email Address / Contact Number',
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
                          // Contact Number Field

                          SizedBox(height: h/40),
                          // Password Field
                          CustomTextField(
                            hintText: 'Password',
                            icon: Icons.lock,
                            obscureText: true,
                            controller: passwordController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              }

                              return null;
                            },
                          ),
                          SizedBox(height: h/90),
                          // Forgot Password
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Get.toNamed('/forgotpassword');
                                  // Get.to(() => OtpinputscrennView());
                                },
                                child: Text(
                                  'Forgot Password?',
                                  style: AppTextstyle.blacksmall
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: h/50),
                          // Sign In Button
                          AppButtonlarge(
                            text: AppLanguage.signinbuttion[AppLanguage.language],
                            onPress: () {
                              if (_formKey.currentState!.validate()) {
                                // Form is valid, proceed with navigation
                                print("Form is valid, proceed with signin.");
                                if (userType == 'Imam') {
                                  Get.to(ImmamProfileCreationScreen());
                                } else if (userType == 'User') {
                                  Get.to(ProfileCreationScreenView());
                                }
                              } else {
                                print("Form validation failed.");
                              }
                            },
                            style: AppTextstyle.whitemid,
                          ),
                          SizedBox(height: h / 90),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("New Here? ",
                                  style: AppTextstyle.blackmid),
                              GestureDetector(
                                onTap: () {
                                  Get.toNamed('/user-signup-screen',arguments: {'userType': userType});
                                },
                                child: Text("Sign Up",
                                    style: AppTextstyle.primarysmall),
                              ),
                            ],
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
