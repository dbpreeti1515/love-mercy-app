import 'package:get/get.dart';

import '../controllers/my_matches_screen_controller.dart';

class MyMatchesScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyMatchesScreenController>(
      () => MyMatchesScreenController(),
    );
  }
}
