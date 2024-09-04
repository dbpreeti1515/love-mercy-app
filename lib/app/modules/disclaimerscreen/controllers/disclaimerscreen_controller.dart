import 'package:get/get.dart';

class DisclaimerscreenController extends GetxController {
  //TODO: Implement DisclaimerscreenController

  final count = 0.obs;
  var isAcknowledged = false.obs; // Observable to track acknowledgment

  // Method to toggle acknowledgment status
  void toggleAcknowledgment() {
    isAcknowledged.value = !isAcknowledged.value;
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
