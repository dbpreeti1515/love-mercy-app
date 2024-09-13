import 'dart:io';
import 'package:camera/camera.dart';
import 'package:get/get.dart';
// import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart';

class ScanGovtIdScreenController extends GetxController {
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
      cameras[0], // Use the first available camera (typically the back camera)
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
      capturedImagePath.value = image.path; // Store the captured image path
    } catch (e) {
      print("Error taking picture: $e");
    }
  }

  Future<void> uploadPicture() async {
    if (capturedImagePath.value.isEmpty) return;

    try {
      File file = File(capturedImagePath.value);
      String fileName = basename(capturedImagePath.value);

      // Upload to Firebase Storage
      // Reference storageRef =
      // FirebaseStorage.instance.ref().child('userIDs/$fileName');
      // await storageRef.putFile(file);

      // String downloadUrl = await storageRef.getDownloadURL();
      print('Image uploaded successfully:');

      // Handle any further logic (e.g., saving the URL in Firestore)

    } catch (e) {
      print("Error uploading image: $e");
    }
  }
}
