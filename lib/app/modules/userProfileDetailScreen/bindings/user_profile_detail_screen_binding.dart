import 'package:get/get.dart';

import '../controllers/user_profile_detail_screen_controller.dart';

class UserProfileDetailScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserProfileDetailScreenController>(
      () => UserProfileDetailScreenController(),
    );
  }
}
