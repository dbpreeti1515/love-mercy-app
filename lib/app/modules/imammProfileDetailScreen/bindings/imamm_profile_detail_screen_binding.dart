import 'package:get/get.dart';

import '../controllers/imamm_profile_detail_screen_controller.dart';

class ImammProfileDetailScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ImammProfileDetailScreenController>(
      () => ImammProfileDetailScreenController(),
    );
  }
}
