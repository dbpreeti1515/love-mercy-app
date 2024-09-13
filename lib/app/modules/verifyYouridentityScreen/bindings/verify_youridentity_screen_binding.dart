import 'package:get/get.dart';

import '../controllers/verify_youridentity_screen_controller.dart';

class VerifyYouridentityScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VerifyYouridentityScreenController>(
      () => VerifyYouridentityScreenController(),
    );
  }
}
