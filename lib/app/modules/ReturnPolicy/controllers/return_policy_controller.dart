import 'package:get/get.dart';

class ReturnPolicyController extends GetxController {
  //TODO: Implement ReturnPolicyController

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }
  var isAgreed = false.obs;

  // Method to toggle the agreement status
  void toggleAgreement() {
    isAgreed.value = !isAgreed.value;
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
