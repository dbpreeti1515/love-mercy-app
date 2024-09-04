import 'package:get/get.dart';

import '../controllers/otpinputscrenn_controller.dart';

class OtpinputscrennBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtpinputscrennController>(
      () => OtpinputscrennController(),
    );
  }
}
