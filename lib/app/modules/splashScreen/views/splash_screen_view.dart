import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/splash_screen_controller.dart';
import 'package:video_player/video_player.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  SplashScreenView({super.key});
  // final controller = SplashScreenController();

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: h ,
            width: w,
            child: Obx(() {
              // Safely access the videoPlayerController's value
              final videoController = controller.videoPlayerController.value;

              if (videoController != null && videoController.value.isInitialized) {
                return AspectRatio(
                  aspectRatio: videoController.value.aspectRatio,
                  child: VideoPlayer(videoController),
                );
              } else {
                return Center(child: CircularProgressIndicator()); // Show loading while initializing
              }
            }),
          ),
        ],
      ),
    );
  }
}
