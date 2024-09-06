import 'package:get/get.dart';

import '../controllers/verify_mobile_screen_controller.dart';

class VerifyMobileScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VerifyMobileScreenController>(
      () => VerifyMobileScreenController(),
    );
  }
}
