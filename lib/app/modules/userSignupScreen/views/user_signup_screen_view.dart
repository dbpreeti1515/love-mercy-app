import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/Policies/LicenseAgreement/views/license_agreement_view.dart';
import 'package:inloveandmercy/app/modules/PrivacyPolicy/views/privacy_policy_view.dart';
import 'package:inloveandmercy/app/modules/ReturnPolicy/views/return_policy_view.dart';
import 'package:inloveandmercy/app/modules/Termsandconditions/views/termsandconditions_view.dart';
import 'package:inloveandmercy/app/modules/consentCookieBannerScreen/views/consent_cookie_banner_screen_view.dart';
import 'package:inloveandmercy/app/modules/disclaimerscreen/views/disclaimerscreen_view.dart';
import 'package:inloveandmercy/app/modules/notificationservice/notificationService.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../data/authFirebase.dart';
import '../../../utils/AppWidgets.dart';
import '../../acceptableuserpolicyscreen/views/acceptableuserpolicyscreen_view.dart';
import '../../otpinputscrenn/views/otpinputscrenn_view.dart';
import '../controllers/user_signup_screen_controller.dart';

class UserSignupScreenView extends GetView<UserSignupScreenController> {
  UserSignupScreenView({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final SignupService _signupService = SignupService();

  final String userType =
      Get.arguments != null && Get.arguments['userType'] != null
          ? Get.arguments['userType']
          : 'User';

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;

    final String subtitleText = userType == 'Imam'
        ? 'Register as an Imam and offer Your Guidance'
        : 'Join Our Community and Find Your Match';

    final String title = userType == 'Imam' ? 'Welcome Imam' : 'Sign Up';

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              Appimages.background,
              fit: BoxFit.cover,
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
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: h / 20),
                Image.asset(
                  Appimages.meshgradient,
                  height: h * 0.25,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Text(title, style: AppTextstyle.primaryMid),
                          SizedBox(height: 10),
                          Text(
                            subtitleText,
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30),
                          CustomTextField(
                            hintText: 'Name',
                            maxlength: 25,

                            icon: Icons.person,
                            controller: nameController,
                            validator: (value) {
                              if (value == null || value.isEmpty)
                                return 'Please enter your name';
                              return null;
                            },
                            onchanged: (value) {
                              // Clear validation error as user types
                              if (_formKey.currentState != null) {
                                _formKey.currentState!.validate();
                              }
                            },
                          ),
                          SizedBox(height: 20),
                          CustomTextField(
                            hintText: 'Email Address',
                            icon: Icons.email,
                            controller: emailController,
                            validator: (value) {
                              if (value == null || value.isEmpty)
                                return 'Please enter your email address';
                              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                                  .hasMatch(value))
                                return 'Please enter a valid email address';
                              return null;
                            },
                            onchanged: (value) {
                              // Clear validation error as user types
                              if (_formKey.currentState != null) {
                                _formKey.currentState!.validate();
                              }
                            },
                          ),
                          SizedBox(height: 20),
                          IntlPhoneField(
                            // controller: contactController, // Bind the controller
                            style: TextStyle(color: kblackColor),
                            dropdownTextStyle: TextStyle(color: kPrimaryColor),
                            showCountryFlag: false,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(

                              // labelText: 'Enter Phone No.',
                              labelStyle: TextStyle(color: kPrimaryColor),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: kPrimaryColor, width: 2),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: kPrimaryColor, width: 2),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: kPrimaryColor, width: 2),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Colors.red, width: 2),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Colors.red, width: 2),
                              ),
                              counterText: "",
                            ),
                            initialCountryCode: 'IN',
                            onChanged: (phone) {
                              contactController.text = phone.completeNumber; // Update controller text
                              print(phone.completeNumber);
                              print(contactController);

                            },
                          ),



                          SizedBox(height: 20),
                          CustomTextField(
                            hintText: 'Password',
                            icon: Icons.lock,
                            obscureText: true,
                            controller: passwordController,
                            validator: (value) {
                              return validatePassword(value);
                            },
                            onchanged: (value) {
                              // Clear validation error as user types
                              if (_formKey.currentState != null) {
                                _formKey.currentState!.validate();
                              }
                            },
                          ),
                          SizedBox(height: 20),
                          CustomTextField(
                            hintText: 'Confirm Password',
                            icon: Icons.lock,
                            obscureText: true,
                            controller: confirmPasswordController,
                            validator: (value) {
                              if (value == null || value.isEmpty)
                                return 'Please confirm your password';
                              if (value != passwordController.text)
                                return 'Passwords do not match';
                              return null;
                            },
                            onchanged: (value) {
                              // Clear validation error as user types
                              if (_formKey.currentState != null) {
                                _formKey.currentState!.validate();
                              }
                            },
                          ),
                          SizedBox(height: 20),
                          Obx(() {
                            return Row(
                              children: [
                                Checkbox(
                                  value: controller.termsAccepted.value,
                                  onChanged: (value) =>
                                      controller.toggleTermsAccepted(),
                                  activeColor: kPrimaryColor,
                                  checkColor: Colors.white,
                                ),
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      text: 'By signing up, you agree to our ',
                                      style: TextStyle(color: Colors.grey),
                                      children: [
                                        TextSpan(
                                          text: 'Terms & Conditions',
                                          style: TextStyle(
                                              color: AppColor.lightpurple,
                                              fontWeight: FontWeight.bold),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () => Get.to(
                                                () => TermsandconditionsView()),
                                        ),
                                        TextSpan(
                                            text: ' and ',
                                            style:
                                                TextStyle(color: Colors.grey)),
                                        TextSpan(
                                          text: 'Privacy Policy.',
                                          style: TextStyle(
                                              color: AppColor.lightpurple,
                                              fontWeight: FontWeight.bold),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () => Get.to(
                                                () => PrivacyPolicyView()),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }),
                          SizedBox(height: 20),
                          Obx(() {
                            return Row(
                              children: [
                                Checkbox(
                                  value: controller.privacyPolicyAccepted.value,
                                  onChanged: (value) => controller
                                      .togglePrivacyAcceptedAccepted(),
                                  activeColor: kPrimaryColor,
                                  checkColor: Colors.white,
                                ),
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      text: 'I agree to these terms, ',
                                      style: TextStyle(color: Colors.grey),
                                      children: [
                                        TextSpan(
                                          text: 'License agreement, ',
                                          style: TextStyle(
                                              color: AppColor.lightpurple,
                                              fontWeight: FontWeight.bold),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () => Get.to(
                                                () => LicenseAgreementView()),
                                        ),
                                        TextSpan(
                                          text: 'Return Policy, ',
                                          style: TextStyle(
                                              color: AppColor.lightpurple,
                                              fontWeight: FontWeight.bold),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () => Get.to(
                                                () => ReturnPolicyView()),
                                        ),
                                        TextSpan(
                                          text: 'Acceptable Use Policy, ',
                                          style: TextStyle(
                                              color: AppColor.lightpurple,
                                              fontWeight: FontWeight.bold),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () => Get.to(() =>
                                                AcceptableuserpolicyscreenView()),
                                        ),
                                        TextSpan(
                                          text: 'Consent cookie banner, ',
                                          style: TextStyle(
                                              color: AppColor.lightpurple,
                                              fontWeight: FontWeight.bold),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () => Get.to(() =>
                                                ConsentCookieBannerScreenView()),
                                        ),
                                        TextSpan(
                                          text: 'Disclaimer',
                                          style: TextStyle(
                                              color: AppColor.lightpurple,
                                              fontWeight: FontWeight.bold),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () => Get.to(
                                                () => DisclaimerscreenView()),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }),
                          SizedBox(height: 30),
                          AppButtonlarge(
                            text: 'Sign Up',
                            onPress: () async {
                              if (_formKey.currentState!.validate()) {
                                if (!controller.termsAccepted.value ||
                                    !controller.privacyPolicyAccepted.value) {
                                  Get.snackbar(
                                    "Terms and Conditions",
                                    "Please accept the terms and conditions to proceed",
                                    backgroundColor: Colors.red,
                                    colorText: Colors.white,
                                    snackPosition: SnackPosition.BOTTOM,
                                  );

                                  final bool isEmailRegistered = await controller.checkIfEmailAlreadyRegistered(emailController.text);
                                  if (isEmailRegistered) {
                                    Get.snackbar(
                                      "Email Already Registered",
                                      "This email is already registered. Please sign in or use another email.",
                                      backgroundColor: Colors.red,
                                      colorText: Colors.white,
                                      snackPosition: SnackPosition.BOTTOM,
                                    );
                                    return; // Exit if email is already registered
                                  }
                                } else {
                                  try {
                                    controller.isLoading.value = true;
                                    controller.checkIfEmailAlreadyRegistered(emailController.text);
                                    controller.checkIfEmailExists(emailController.text);
                                    NotificationService notificationservice = NotificationService();
                                    await _signupService.signUpUser(

                                      context: context,
                                      name: nameController.text,
                                      email: emailController.text,
                                      contactNumber: contactController.text,
                                      password: passwordController.text,
                                      userType: userType,
                                      deviceToken:await notificationservice.getToken(),
                                      playerToken: await notificationservice.getPlayerId()
                                    );

                                    // await
                              // Get.to(() => OtpinputscrennView(), arguments: {
                              //   'name': nameController.text,
                              //   'email': emailController.text,
                              //   'contactNumber': contactController.text,
                              //   'password': passwordController.text,
                              //   'userType': userType,
                              //   'verificationId': verificationid,
                              // });

                                  } catch (e) {
                                    Get.snackbar(
                                      "Signup Error",
                                      e.toString(),
                                      backgroundColor: Colors.red,
                                      colorText: Colors.white,
                                      snackPosition: SnackPosition.BOTTOM,
                                    );
                                  }finally{
                                    controller.isLoading.value = false;
                                  }
                                }
                              }
                            },

                          ),
                          SizedBox(height: h / 90),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Already a member?",
                                  style: AppTextstyle.blackmid),
                              GestureDetector(
                                onTap: () => Get.toNamed('/usersigninscreen'),
                                child: Text(" Sign In",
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
          // Loading overlay
          Obx(() {
            return controller.isLoading.value
                ? Container(
                    color: Colors.black
                        .withOpacity(0.5), // Slightly dark background
                    child: Center(
                      child: CircularProgressIndicator(
                        valueColor:
                            AlwaysStoppedAnimation<Color>(kPrimaryColor),
                        strokeWidth: 6,
                      ),
                    ),
                  )
                : SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
