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
                        Get.offAll(() => SelfieConfirmationScreenView(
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

    // Create a path for the dimmed area
    final path = Path()..addRect(rect);

    // Create the oval path to cut out
    final ovalPath = Path()
      ..addOval(Rect.fromLTWH(
        size.width * 0.05, // Slightly inset horizontally for a better look
        size.height * 0.1, // Slightly inset vertically for a better look
        size.width * 0.9,  // Oval width
        size.height * 0.8, // Oval height
      ));

    // Use even-odd filling to create the cutout effect
    path.addPath(ovalPath, Offset.zero);
    path.fillType = PathFillType.evenOdd;

    // Draw the combined path (dimmed background with oval cutout)
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false; // No need to repaint unless size changes
  }
}
