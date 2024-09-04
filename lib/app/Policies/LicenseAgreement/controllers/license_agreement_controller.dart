import 'package:get/get.dart';

class LicenseAgreementController extends GetxController {
  //TODO: Implement LicenseAgreementController

  final count = 0.obs;
  var isAgreed = false.obs; // Observable to track agreement

  // Method to toggle agreement status
  void toggleAgreement() {
    isAgreed.value = !isAgreed.value;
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

  void increment() => count.value++;
}
