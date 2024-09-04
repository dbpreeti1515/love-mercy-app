import 'package:get/get.dart';

import '../controllers/usersigninscreen_controller.dart';

class UsersigninscreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UsersigninscreenController>(
      () => UsersigninscreenController(),
    );
  }
}
