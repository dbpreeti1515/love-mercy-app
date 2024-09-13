import 'package:get/get.dart';

import '../controllers/all_imam_screen_controller.dart';

class AllImamScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllImamScreenController>(
      () => AllImamScreenController(),
    );
  }
}
