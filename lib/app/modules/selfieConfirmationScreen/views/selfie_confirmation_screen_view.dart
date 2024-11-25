import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:path/path.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../session_Management/sessionManagement.dart';


class SelfieConfirmationScreenView extends StatefulWidget {
  final String imagePath;

  const SelfieConfirmationScreenView({Key? key, required this.imagePath}) : super(key: key);

  @override
  _SelfieConfirmationScreenViewState createState() => _SelfieConfirmationScreenViewState();
}

class _SelfieConfirmationScreenViewState extends State<SelfieConfirmationScreenView> {
  final sessionManager = SessionManager();
  final isLoading = false.obs;

  Future<void> uploadSelfie() async {
    isLoading.value = true;
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("No user ID found in session.");
        isLoading.value = false; // Stop loading if there's an error
        return;
      }

      File file = File(widget.imagePath);
      String fileName = "selfie_$userId${basename(widget.imagePath)}";

      // Upload to Firebase Storage
      Reference storageRef = FirebaseStorage.instance.ref().child('userSelfies/$fileName');
      await storageRef.putFile(file);

      // Get the download URL
      String downloadUrl = await storageRef.getDownloadURL();

      // Save the download URL to Firestore under the user's document
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'selfieUrl': downloadUrl,
      });

      print('Selfie uploaded and URL saved successfully.');
      Get.offNamed("/profile-verify-badge-screen"); // Navigate after success
    } catch (e) {
      print("Error uploading selfie: $e");
    } finally {
      isLoading.value = false; // Stop loading after process
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Obx(() {
        return Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.08, vertical: h * 0.03),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: h / 15),
                  AppTextNunito(text: "Capture Your Photo", style: AppTextstyle.primarysmall),
                  AppTextNunito(
                    text: "Please take a clear selfie to complete your profile",
                    textAlign: TextAlign.center,
                    style: AppTextstyle.greysmall,
                  ),
                  SizedBox(height: h * 0.05),

                  // Display captured image
                  Image.file(
                    File(widget.imagePath),
                    fit: BoxFit.cover,
                    width: w,
                    height: h / 2,
                  ),
                  SizedBox(height: h * 0.05),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      AppButtonlarge(
                        color: Colors.white,
                        width: w / 3.5,
                        text: "Take Again",
                        style: AppTextstyle.blacksmall,
                        onPress: () {
                          Get.back();
                        },
                      ),
                      AppButtonlarge(
                        width: w / 3.5,
                        text: "Confirm",
                        onPress: uploadSelfie,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Loading overlay
            if (isLoading.value)
              Container(
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
          ],
        );
      }),
    );
  }
}
