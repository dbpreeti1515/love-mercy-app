import 'package:get/get.dart';

import '../controllers/my_subcription_screen_controller.dart';

class MySubcriptionScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MySubcriptionScreenController>(
      () => MySubcriptionScreenController(),
    );
  }
}
