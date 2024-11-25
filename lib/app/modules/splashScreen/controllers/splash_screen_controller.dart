import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../../navbar.dart';
import '../../ImmamScreens/ProfileCreation/ImmamProfileCreation.dart';
import '../../ImmamScreens/navBar/ImmamNavBar/NavBaar.dart';
import '../../profileCreationScreen/views/profile_creation_screen_view.dart';
import '../../session_Management/sessionManagement.dart';

class SplashScreenController extends GetxController {
  Rxn<VideoPlayerController> videoPlayerController = Rxn<VideoPlayerController>(); // Observable for the video player
  final SessionManager sessionManager = SessionManager();
  final FirebaseFirestore firestore = FirebaseFirestore.instance; // Firestore instance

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

      // Listen for video end event and navigate to the next screen
      videoPlayerController.value!.addListener(() {
        if (videoPlayerController.value!.value.position == videoPlayerController.value!.value.duration) {
          _checkSession(); // Check the session after the video ends
        }
      });
    });
  }

  void _checkSession() async {
    final session = await sessionManager.getUserSession();
    final userId = session['userId'];
    final userType = session['userType'];

    if (userId != null && userType != null) {
      // Fetch the user profile data from Firestore
      final docSnapshot = await firestore.collection(userType == 'Imam' ? 'imams' : 'users').doc(userId).get();

      if (docSnapshot.exists) {
        final profileData = docSnapshot.data();

        // Check if the profile is complete
        if (profileData != null && profileData['profileStatus'] == 'complete') {
          // Navigate to the appropriate home screen
          if (userType == 'Imam') {
            Get.off(
                  () => ImmamNavigationBar(),
              arguments: {
                'userId': userId,
                'userType': userType,
              },
            );
          } else {
            Get.off(
                  () => CustomNavigationBar(),
              arguments: {
                'userId': userId,
                'userType': userType,
              },
            );
          }
        } else {
          // Redirect to the respective profile creation screen based on user type
          if (userType == 'Imam') {
            Get.offAll(
                  () => ImmamProfileCreationScreen(),
              arguments: {'userId': userId, 'userType': userType},
            );
          } else {
            Get.offAllNamed(
              '/profile-creation-screen',
              arguments: {'userId': userId, 'userType': userType},
            );
          }
        }
      } else {
        // If no profile found, redirect to onboarding
        Get.offNamed('/get-start');
      }
    } else {
      // If no session exists, redirect to onboarding
      Get.offNamed('/get-start');
    }
  }

  @override
  void onClose() {
    // Dispose of the VideoPlayerController when the controller is closed
    videoPlayerController.value?.dispose();
    super.onClose();
  }
}
