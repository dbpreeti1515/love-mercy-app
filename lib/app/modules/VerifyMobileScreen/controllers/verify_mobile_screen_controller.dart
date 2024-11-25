import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class VerifyMobileScreenController extends GetxController {
  //TODO: Implement VerifyMobileScreenController

  List<TextEditingController> otpControllers = List.generate(4, (_) => TextEditingController());

  // Timer-related variables
  final resendCodeTime = 30.obs; // Countdown time (in seconds)
  final isResendEnabled = false.obs; // Controls whether the "Resend Code" is enabled
  late Timer _timer;
  final focusNodes = List.generate(4, (_) => FocusNode()); // Add this line

  @override
  void onInit() {
    startTimer(); // Start the timer when the controller is initialized
    super.onInit();
  }

  @override
  void onClose() {
    _timer.cancel(); // Cancel the timer when the controller is closed
    super.onClose();
  }

  // Method to set OTP value based on the index of the TextField
  void setOtpValue(int index, String value) {
    otpControllers[index].text = value;
  }

  // Method to verify the OTP
  void verifyOtp(String enteredOtp) {
    String actualOtp = otpControllers.map((controller) => controller.text).join(); // Combine the otp list into a single string
    if (actualOtp == enteredOtp) {
      // Logic for OTP verification
      print("OTP is correct");
    } else {
      // Handle incorrect OTP
      print("OTP is incorrect");
    }
  }

  // Start the timer for the resend button
  void startTimer() {
    isResendEnabled.value = false; // Disable resend button at the start
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (resendCodeTime.value == 0) {
        isResendEnabled.value = true; // Enable the resend button
        _timer.cancel(); // Stop the timer when countdown reaches zero
      } else {
        resendCodeTime.value--; // Decrease the countdown value
      }
    });
  }

  // Method to restart the timer (for resending code)
  void restartTimer() {
    resendCodeTime.value = 30; // Reset the countdown to 30 seconds
    startTimer(); // Start the timer again
  }
}
