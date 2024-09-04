import 'package:get/get.dart';

class ConsentCookieBannerScreenController extends GetxController {
  //TODO: Implement ConsentCookieBannerScreenController

  final count = 0.obs;
  var isConsentGiven = false.obs; // Observable to track consent

  // Method to toggle consent status
  void toggleConsent() {
    isConsentGiven.value = !isConsentGiven.value;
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
