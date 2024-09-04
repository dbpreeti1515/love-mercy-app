import 'package:get/get.dart';

import '../controllers/license_agreement_controller.dart';

class LicenseAgreementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LicenseAgreementController>(
      () => LicenseAgreementController(),
    );
  }
}
