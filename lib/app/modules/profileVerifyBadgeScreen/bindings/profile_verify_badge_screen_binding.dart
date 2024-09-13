import 'package:get/get.dart';

import '../controllers/profile_verify_badge_screen_controller.dart';

class ProfileVerifyBadgeScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileVerifyBadgeScreenController>(
      () => ProfileVerifyBadgeScreenController(),
    );
  }
}
