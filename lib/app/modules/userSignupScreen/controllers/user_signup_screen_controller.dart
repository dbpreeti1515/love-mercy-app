import 'package:get/get.dart';

class UserSignupScreenController extends GetxController {
  // Reactive variables for checkbox states
  final termsAccepted = false.obs;
  final privacyPolicyAccepted = false.obs;
  var isLoading = false.obs;

  // Method to toggle the terms checkbox
  void toggleTermsAccepted() {
    termsAccepted.value = !termsAccepted.value;
  }

  // Method to toggle the additional terms checkbox
  void togglePrivacyAcceptedAccepted() {
    privacyPolicyAccepted.value = !privacyPolicyAccepted.value;
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
