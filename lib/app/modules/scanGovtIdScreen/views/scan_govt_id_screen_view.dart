import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../controllers/scan_govt_id_screen_controller.dart';

class ScanGovtIdScreenView extends GetView<ScanGovtIdScreenController> {
  const ScanGovtIdScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(CupertinoIcons.back),
        ),
        title: AppTextRoboto(
          text: 'Upload Your Government ID',
          style: AppTextstyle.primarysmall,
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        return Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  if (!controller.isCameraInitialized.value)
                    const Center(child: CircularProgressIndicator())
                  else
                    Column(
                      children: [
                        SizedBox(height: h / 30),
                        Container(
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppTextRoboto(
                                text: "1. Place your ID within the frame.",
                                style: AppTextstyle.blacksmall,
                              ),
                              const SizedBox(height: 8),
                              AppTextRoboto(
                                text: "2. Ensure all details are clear and legible.",
                                style: AppTextstyle.blacksmall,
                              ),
                              const SizedBox(height: 8),
                              AppTextRoboto(
                                text: "3. Hold steady until the scan is complete.",
                                style: AppTextstyle.blacksmall,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: h / 30),

                        // Framed Camera Preview with outer border and corner borders inside
                        Stack(
                          children: [
                            Container(
                              width: w / 1.1,
                              height: h / 1.65,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.green,
                                  width: 4,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(7),
                                child: controller.capturedImagePath.isNotEmpty
                                    ? Image.file(
                                  File(controller.capturedImagePath.value),
                                  fit: BoxFit.fill,
                                )
                                    : CameraPreview(controller.cameraController),
                              ),
                            ),
                            Positioned(
                              top: 10,
                              left: 10,
                              right: 10,
                              bottom: 10,
                              child: CustomPaint(
                                painter: InnerCornerBorderPainter(),
                                child: Container(),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: h / 40),

                        // Capture or Upload Button
                        controller.capturedImagePath.isEmpty
                            ? AppButtonlarge(
                          text: "Capture",
                          onPress: () async {
                            await controller.takePicture();
                          },
                        )
                            : AppButtonlarge(
                          text: "Upload",
                          onPress: () async {
                            await controller.uploadPicture();
                            Get.back();
                          },
                        ),
                      ],
                    ),
                ],
              ),
            ),

            // Loading overlay
            if (controller.isLoading.value)
              Container(
                color: Colors.black.withOpacity(0.5),
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
          ],
        );
      }),
    );
  }
}

// Custom Painter for inner corner borders
class InnerCornerBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    const double cornerLength = 40;
    const double offset = 10;

    // Draw top-left corner
    canvas.drawLine(Offset(offset, offset), Offset(offset + cornerLength, offset), paint);
    canvas.drawLine(Offset(offset, offset), Offset(offset, offset + cornerLength), paint);

    // Draw top-right corner
    canvas.drawLine(Offset(size.width - offset, offset), Offset(size.width - offset - cornerLength, offset), paint);
    canvas.drawLine(Offset(size.width - offset, offset), Offset(size.width - offset, offset + cornerLength), paint);

    // Draw bottom-left corner
    canvas.drawLine(Offset(offset, size.height - offset), Offset(offset + cornerLength, size.height - offset), paint);
    canvas.drawLine(Offset(offset, size.height - offset), Offset(offset, size.height - offset - cornerLength), paint);

    // Draw bottom-right corner
    canvas.drawLine(Offset(size.width - offset, size.height - offset), Offset(size.width - offset - cornerLength, size.height - offset), paint);
    canvas.drawLine(Offset(size.width - offset, size.height - offset), Offset(size.width - offset, size.height - offset - cornerLength), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
