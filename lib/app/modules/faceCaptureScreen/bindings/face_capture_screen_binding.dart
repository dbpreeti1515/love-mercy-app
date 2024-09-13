import 'package:get/get.dart';

import '../controllers/face_capture_screen_controller.dart';

class FaceCaptureScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FaceCaptureScreenController>(
      () => FaceCaptureScreenController(),
    );
  }
}
