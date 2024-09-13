import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../selfieConfirmationScreen/views/selfie_confirmation_screen_view.dart';
import '../controllers/face_capture_screen_controller.dart';

class FaceCaptureScreenView extends GetView<FaceCaptureScreenController> {
  const FaceCaptureScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Obx(() {
        if (!controller.isCameraInitialized.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Stack(
          children: [
            // Camera preview covering most of the screen
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              bottom: h / 8, // Adjust the bottom space to make space for the button
              child: CameraPreview(controller.cameraController),
            ),

            // Dimmed background with the oval area cut out
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              bottom: h / 8, // Make sure this matches the camera preview area
              child: CustomPaint(
                painter: DimOvalPainter(),
              ),
            ),

            // Capture Button outside the camera area
            Positioned(
              bottom: 0, // Align with the bottom of the screen
              left: 0,
              right: 0,
              child: Container(
                color: Colors.white,
                height: h / 8, // Adjust the height of the button area
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Capture Button
                    GestureDetector(
                      onTap: () async {
                        await controller.takePicture();
                        Get.to(() => SelfieConfirmationScreenView(
                          imagePath: controller.capturedImagePath.value,
                        ));
                      },
                      child: Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                        ),
                        child: const Center(
                          child: Icon(Icons.camera_alt, color: Colors.white, size: 32),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

// CustomPainter to create dimming effect outside the oval
class DimOvalPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(0.7) // Dimmed color outside the oval
      ..style = PaintingStyle.fill;

    // Draw a rectangle filling the whole screen (dimmed background)
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.drawRect(rect, paint);

    // Cut out an oval shape from the middle
    final ovalPath = Path()
      ..addOval(Rect.fromLTWH(size.width * 0.0, size.height * 0.05, size.width * 1.0, size.height * 0.9))
      ..fillType = PathFillType.evenOdd; // Ensures we cut out the oval area

    // Apply the oval mask (cut out the oval area)
    canvas.drawPath(ovalPath, Paint()..blendMode = BlendMode.clear);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false; // No need to repaint unless size changes
  }
}
