import 'package:get/get.dart';

class AcceptableuserpolicyscreenController extends GetxController {
  //TODO: Implement AcceptableuserpolicyscreenController
  var isAgreed = false.obs; // Observable to track agreement

  // Method to toggle agreement status
  void toggleAgreement() {
    isAgreed.value = !isAgreed.value;
  }
  final count = 0.obs;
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
