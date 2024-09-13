import 'dart:io';
import 'package:camera/camera.dart';
import 'package:get/get.dart';

class FaceCaptureScreenController extends GetxController {
  late CameraController cameraController;
  var isCameraInitialized = false.obs;
  var capturedImagePath = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    cameraController = CameraController(
      cameras[1], // Use the front camera
      ResolutionPreset.high,
    );
    await cameraController.initialize();
    isCameraInitialized.value = true;
  }

  @override
  void onClose() {
    cameraController.dispose();
    super.onClose();
  }

  Future<void> takePicture() async {
    if (!cameraController.value.isInitialized) return;

    try {
      final image = await cameraController.takePicture();
      capturedImagePath.value = image.path; // Save the captured image path
    } catch (e) {
      print("Error taking picture: $e");
    }
  }
}
