import 'package:get/get.dart';

import '../controllers/all_chat_screen_controller.dart';

class AllChatScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllChatScreenController>(
      () => AllChatScreenController(),
    );
  }
}
