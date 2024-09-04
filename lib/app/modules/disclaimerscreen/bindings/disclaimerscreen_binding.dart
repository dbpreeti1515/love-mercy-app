import 'package:get/get.dart';

import '../controllers/disclaimerscreen_controller.dart';

class DisclaimerscreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DisclaimerscreenController>(
      () => DisclaimerscreenController(),
    );
  }
}
