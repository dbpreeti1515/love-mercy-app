import 'package:get/get.dart';

class MySubcriptionScreenController extends GetxController {
  // Observable to track the current index of the Swiper
  RxInt currentIndex = 0.obs;

  @override
  void onInit() {
    // This method is called when the controller is initialized
    super.onInit();
  }

  @override
  void onReady() {
    // This method is called when the controller's dependencies are ready
    super.onReady();
  }

  @override
  void onClose() {
    // This method is called when the controller is closed
    super.onClose();
  }

  // Method to update the Swiper's current index
  void updateCurrentIndex(int index) {
    currentIndex.value = index; // Update the observable currentIndex
  }
}
