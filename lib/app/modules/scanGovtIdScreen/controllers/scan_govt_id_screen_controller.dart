import 'dart:io';
import 'package:camera/camera.dart';
import 'package:get/get.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../session_Management/sessionManagement.dart';


class ScanGovtIdScreenController extends GetxController {
  late CameraController cameraController;
  var isCameraInitialized = false.obs;
  var capturedImagePath = ''.obs;
  final sessionManager = SessionManager();
  final isLoading = false.obs; // Loading state observable

  @override
  void onInit() {
    super.onInit();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    cameraController = CameraController(
      cameras[0],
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
      capturedImagePath.value = image.path;
    } catch (e) {
      print("Error taking picture: $e");
    }
  }

  Future<void> uploadPicture() async {
    if (capturedImagePath.value.isEmpty) return;

    isLoading.value = true; // Start loading
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("No user ID found in session.");
        isLoading.value = false; // Stop loading if user ID not found
        return;
      }

      File file = File(capturedImagePath.value);
      String fileName = basename(capturedImagePath.value);

      // Upload to Firebase Storage
      Reference storageRef = FirebaseStorage.instance.ref().child('userIDs/$fileName');
      await storageRef.putFile(file);

      // Get the download URL
      String downloadUrl = await storageRef.getDownloadURL();

      // Save the download URL to Firestore under the user's document
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'govtIdImageUrl': downloadUrl,
      });

      print('Image uploaded and URL saved successfully.');
    } catch (e) {
      print("Error uploading image: $e");
    } finally {
      isLoading.value = false; // Stop loading after upload
    }
  }
}
