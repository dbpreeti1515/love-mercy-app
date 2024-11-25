import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/authFirebase.dart';

class OtpinputscrennController extends GetxController {
  // List of TextEditingControllers for OTP input
  List<TextEditingController> otpControllers = List.generate(6, (_) => TextEditingController());
  var isLoading = false.obs; // Loading indicator
  final focusNodes = List.generate(6, (_) => FocusNode()); // Add this line

  // Timer-related variables
  final resendCodeTime = 30.obs; // Countdown time (in seconds)
  final isResendEnabled = false.obs; // Controls whether the "Resend Code" is enabled
  late Timer _timer;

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
  // Future<void> resendOtp() async {
  //   try {
  //     isLoading.value = true;
  //     // Call your service to resend OTP
  //     print("Resending OTP...");
  //     final response = await SignupService().resendOtp(contactNumber);
  //
  //     // Example: Call a service to resend OTP (replace with actual logic)
  //     await SignupService.resendOtp(contactNumber);
  //
  //   } catch (e) {
  //     Get.snackbar(
  //       'Error',
  //       'Failed to resend OTP. Please try again later.',
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.red,
  //       colorText: Colors.white,
  //     );
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
}
