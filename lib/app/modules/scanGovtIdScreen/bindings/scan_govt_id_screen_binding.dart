import 'package:get/get.dart';

import '../controllers/scan_govt_id_screen_controller.dart';

class ScanGovtIdScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScanGovtIdScreenController>(
      () => ScanGovtIdScreenController(),
    );
  }
}
