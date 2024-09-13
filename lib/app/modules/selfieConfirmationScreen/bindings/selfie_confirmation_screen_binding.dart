import 'package:get/get.dart';

import '../controllers/selfie_confirmation_screen_controller.dart';

class SelfieConfirmationScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SelfieConfirmationScreenController>(
      () => SelfieConfirmationScreenController(),
    );
  }
}
