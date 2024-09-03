import 'package:get/get.dart';

import '../controllers/user_signup_screen_controller.dart';

class UserSignupScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserSignupScreenController>(
      () => UserSignupScreenController(),
    );
  }
}
