import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/appInfo/thanku_screen.dart';
import '../../../data/authFirebase.dart';
import '../../../utils/AppWidgets.dart';
import '../../ImmamScreens/ProfileCreation/ImmamProfileCreation.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import '../../notificationservice/notificationService.dart';
import '../../profileCreationScreen/views/avtarSelection.dart';
import '../../session_Management/sessionManagement.dart';
import '../controllers/otpinputscrenn_controller.dart';

class OtpinputscrennView extends GetView<OtpinputscrennController> {
  OtpinputscrennView({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final SignupService _signupService = SignupService();

  @override
  Widget build(BuildContext context) {
    final OtpinputscrennController controller = Get.put(OtpinputscrennController());
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;

    final String name = Get.arguments?['name'] ?? '';
    final String email = Get.arguments?['email'] ?? '';
    final String contactNumber = Get.arguments?['contactNumber'] ?? '';
    final String password = Get.arguments?['password'] ?? '';
    final String userType = Get.arguments?['userType'] ?? '';
    final String verificationId = Get.arguments?['verificationId'] ?? '';
    final SessionManager sessionManager = SessionManager();

    print("Received Arguments - Name: $name, Email: $email, Contact: $contactNumber, UserType: $userType, Verification ID : $verificationId");

    return Scaffold(
      body: Stack(
        children: [
          // Main content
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
                SizedBox(height: h / 8),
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
                          Text('Enter Your Code', style: AppTextstyle.primaryMid),
                          SizedBox(height: 10),
                          Text(
                            'Enter the 6-digit code sent to your phone number to verify your account.',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(
                              6,
                                  (index) => SizedBox(
                                width: 50,
                                child: TextField(
                                  controller: controller.otpControllers[index],
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  maxLength: 1,
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: kPrimaryColor,
                                  ),
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(color: kPrimaryColor),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    counterText: '',
                                  ),
                                  onChanged: (value) {
                                    if (value.length == 1 && index < 5) {
                                      FocusScope.of(context).nextFocus();
                                    } else if (value.isEmpty && index > 0) {
                                      FocusScope.of(context).previousFocus();
                                    }
                                  },
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: h / 60),
                          Obx(() {
                            return controller.resendCodeTime.value == 0
                                ? TextButton(
                              onPressed: () {
                                controller.restartTimer();
                                _signupService.resendOtp(contactNumber);
                              },
                              child: Text(
                                'Resend Code',
                                style: TextStyle(color: kPrimaryColor),
                              ),
                            )
                                : Text(
                              'Resend code in ${controller.resendCodeTime.value} seconds',
                              style: TextStyle(color: Colors.grey),
                            );
                          }),
                          SizedBox(height: h / 60),
                          AppButtonlarge(
                            text: "Verify",
                            onPress: () async {
                              controller.isLoading.value = true; // Show loading overlay
                              String otp = controller.otpControllers.map((c) => c.text).join();
                              print("Entered OTP: $otp");
                              NotificationService notificationservice = NotificationService();


                              if (otp.length == 6) {
                                try {
                                  String? userId = await _signupService.verifyOTPAndCreateUser(
                                    otp: otp,
                                    name: name,
                                    email: email,
                                    contactNumber: contactNumber,
                                    password: password,
                                    userType: userType,
                                    // profileVisits: 0, // Initialize profile visits
                                    verificationId: verificationId,
                                    playerid: await notificationservice.getPlayerId(),
                                    deviceToken:await notificationservice.getToken()
                                  );

                                  if (userId != null) {
                                    print("Verification successful, User ID: $userId, User Type = $userType");
                                    await sessionManager.saveUserSession(userId, userType);

                                    if (userType.toLowerCase() == "imam") {
                                      Get.offAll(
                                            () => ImmamProfileCreationScreen(),
                                        arguments: {'userId': userId, 'userType': userType},
                                      );
                                    } else {
                                      Get.offAll(ThankuScreen(userId:userId,userType:userType));
                                      // Get.offAllNamed("/verify-youridentity-screen",arguments: {'userId': userId, 'userType': userType});
                                      // Get.offAllNamed(
                                      //   '/profile-creation-screen',
                                      //   arguments: {'userId': userId, 'userType': userType},
                                      // );

                                    }
                                  } else {
                                    Get.snackbar(
                                      'Verification Failed',
                                      'Invalid OTP or user creation failed.',
                                      backgroundColor: Colors.red,
                                      colorText: Colors.white,
                                      snackPosition: SnackPosition.BOTTOM,
                                     );
                                  }
                                } catch (e) {
                                  Get.snackbar(
                                    'Verification Failed',
                                    'Invalid OTP. Please try again.',
                                    backgroundColor: Colors.red,
                                    colorText: Colors.white,
                                    snackPosition: SnackPosition.BOTTOM,
                                  );
                                } finally {
                                  controller.isLoading.value = false; // Hide loading overlay
                                }
                              } else {
                                Get.snackbar(
                                  'Invalid OTP',
                                  'Please enter a valid 6-digit OTP.',
                                  backgroundColor: Colors.red,
                                  colorText: Colors.white,
                                  snackPosition: SnackPosition.BOTTOM,
                                );
                                controller.isLoading.value = false;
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
          // Loading overlay
          Obx(() {
            return controller.isLoading.value
                ? Container(
              color: Colors.black.withOpacity(0.5), // Slightly dark background
              child: Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(kPrimaryColor),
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
