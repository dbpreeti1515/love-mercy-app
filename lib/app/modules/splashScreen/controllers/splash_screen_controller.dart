import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../../navbar.dart';
import '../../ImmamScreens/navBar/ImmamNavBar/NavBaar.dart';
import '../../session Management/sessionManagement.dart';

class SplashScreenController extends GetxController {
  Rxn<VideoPlayerController> videoPlayerController = Rxn<VideoPlayerController>(); // Make it observable
  final SessionManager sessionManager = SessionManager();

  @override
  void onInit() {
    super.onInit();
    initializeVideo();
  }

  void initializeVideo() {
    VideoPlayerController controller = VideoPlayerController.asset('assets/video/splash_screen.mp4');
    controller.initialize().then((_) {
      videoPlayerController.value = controller; // Set the controller once initialized
      videoPlayerController.value!.play();
      videoPlayerController.value!.setLooping(false);

      // Listen for video end event and navigate to the new screen
      videoPlayerController.value!.addListener(() {
        if (videoPlayerController.value!.value.position == videoPlayerController.value!.value.duration) {
          Get.offNamed('/get-start'); // Replace with your target screen route
          _checkSession();
        }
      });
    });
  }
  void _checkSession() async {
    final session = await sessionManager.getUserSession();
    final userId = session['userId'];
    final userType = session['userType'];

    if (userId != null && userType != null) {
      if (userType == 'Imam') {
        Get.off(
              () => ImmamNavigationBar(),
          arguments: {
            'userId': userId,
            'userType': userType
          },
        );
      } else {
        Get.off(
              () => CustomNavigationBar(),
          arguments: {
            'userId': userId,
            'userType': userType
          },
        );
      }
    } else {
      Get.offNamed('/get-start'); // Redirect to onboarding if no session
    }
  }  @override
  void onClose() {
    // Dispose of the VideoPlayerController when the controller is closed
    videoPlayerController.value?.dispose();
    super.onClose();
  }
}
