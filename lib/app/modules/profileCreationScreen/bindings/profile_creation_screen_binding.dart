import 'package:get/get.dart';

import '../controllers/profile_creation_screen_controller.dart';

class ProfileCreationScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileCreationScreenController>(
      () => ProfileCreationScreenController(),
    );
  }
}
