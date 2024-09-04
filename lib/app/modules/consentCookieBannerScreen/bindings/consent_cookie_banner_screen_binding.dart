import 'package:get/get.dart';

import '../controllers/consent_cookie_banner_screen_controller.dart';

class ConsentCookieBannerScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConsentCookieBannerScreenController>(
      () => ConsentCookieBannerScreenController(),
    );
  }
}
