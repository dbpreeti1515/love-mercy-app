import 'package:get/get.dart';

import '../controllers/acceptableuserpolicyscreen_controller.dart';

class AcceptableuserpolicyscreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AcceptableuserpolicyscreenController>(
      () => AcceptableuserpolicyscreenController(),
    );
  }
}
