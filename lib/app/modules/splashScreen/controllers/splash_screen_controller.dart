import 'package:get/get.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _navigateToNextScreen();
  }

  @override

  void _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2)); // Wait for 2 seconds
    Get.offNamed('/nextScreen'); // Replace '/nextScreen' with the actual route name
  }
}
