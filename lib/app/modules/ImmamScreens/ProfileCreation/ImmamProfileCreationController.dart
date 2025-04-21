import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/Model/ImmamModel.dart';
import '../../session_Management/sessionManagement.dart';
import '../navBar/ImmamNavBar/NavBaar.dart';

class ImmamProfileController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  late String userId;
  late String userType;
  var isLoading = true.obs;
  final RxString loggedInImmamName = ''.obs;
  final ImagePicker _picker = ImagePicker();
  XFile? profileImage;
  RxString profileImageUrl = ''.obs;
  var isSunniAgreementChecked = false.obs;
  @override
  void onInit() {
    super.onInit();
    userId = Get.arguments['userId'] ?? '';
    userType = Get.arguments['userType'] ?? 'user';
    fetchLoggedInUserData();
    print("User ID: $userId, User Type: $userType");
  } // Image picker method

  Future<void> pickImage() async {
    // Show options to the user
    final ImageSource? source = await showDialog<ImageSource>(
      context: Get.context!,
      builder: (BuildContext context) => AlertDialog(
        title: Text("Choose Image Source"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.camera),
              title: Text("Camera"),
              onTap: () => Navigator.of(context).pop(ImageSource.camera),
            ),
            ListTile(
              leading: Icon(Icons.photo),
              title: Text("Gallery"),
              onTap: () => Navigator.of(context).pop(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    // Check if a source was selected
    if (source != null) {
      final pickedFile = await _picker.pickImage(source: source);
      if (pickedFile != null) {
        profileImage = pickedFile;
        isLoading.value = true; // Show loading indicator while uploading
        await uploadProfileImage(File(pickedFile.path));
      }
    }
  }

  // Upload profile image to Firestore or storage (requires implementation)
  Future<void> uploadProfileImage(File imageFile) async {
    try {
      final storageRef = FirebaseStorage.instance.ref().child(
          'profile_images/${userId}_${DateTime.now().millisecondsSinceEpoch}.jpg');

      // Upload the file to Firebase Storage
      final uploadTask = storageRef.putFile(imageFile);
      final snapshot = await uploadTask;

      // Get the download URL of the uploaded image
      final downloadUrl = await snapshot.ref.getDownloadURL();

      // Update `profileImageUrl` with the downloaded URL
      profileImageUrl.value = downloadUrl;

      // Optionally save the URL to Firestore for persistent storage
      await _firestore.collection('imams').doc(userId).update({
        'profileImageUrl': downloadUrl,
      });

      Get.snackbar("Success", "Profile image updated successfully.",backgroundColor: Colors.green);
    } catch (e) {
      print("Error uploading profile image: $e");
      Get.snackbar("Error", "$e.");
    } finally {
      isLoading.value = false; // Stop loading indicator
    }
  } // Form fields

  var selectedGender = ''.obs;
  var isPremaritalChecked = false.obs;
  var isWaliChecked = false.obs;

  // Form Text Controllers
  TextEditingController locationController = TextEditingController();
  TextEditingController accreditationController = TextEditingController();
  TextEditingController languagesSpokenController = TextEditingController();
  TextEditingController specialtyServiceController = TextEditingController();
  TextEditingController yearsAsImamController = TextEditingController();
  Future<void> reloadData() async {
    isLoading.value = true;
    await fetchLoggedInUserData(); // Reload all data

    isLoading.value = false;
  }

  // Select Gender
  void selectGender(String gender) {
    selectedGender.value = gender;
  }

  Future<void> fetchLoggedInUserData() async {
    try {
      final SessionManager sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId != null) {
        final userDoc = await _firestore.collection('imams').doc(userId).get();
        if (userDoc.exists) {
          final data = userDoc.data();
          if (data != null) {
            // Populate the reactive fields with data
            loggedInImmamName.value = data['name'] ?? '';
            profileImageUrl.value = data['profileImageUrl'] ?? '';
            selectedGender.value = data['gender'] ?? '';
            locationController.text = data['location'] ?? '';
            accreditationController.text = data['accreditation'] ?? '';
            languagesSpokenController.text = data['languagesSpoken'] ?? '';
            specialtyServiceController.text = data['specialtyService'] ?? '';
            yearsAsImamController.text = data['yearsAsImam']?.toString() ?? '';
            isPremaritalChecked.value = data['offersPremaritalConsultations'] ?? false;
            isWaliChecked.value = data['offersWaliService'] ?? false;
          }
        }
      }
    } catch (e) {
      print("Error fetching logged-in user data: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Validate form fields
  bool validateForm() {
    if (!isSunniAgreementChecked.value) {
      Get.snackbar(
        "Error",
        "You must agree to the Sunni agreement before submitting.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    if (selectedGender.value.isEmpty) {
      Get.snackbar("Error", "Please select a gender",backgroundColor: Colors.red,colorText: Colors.white);
      return false;
    }
    if (locationController.text.isEmpty) {
      Get.snackbar("Error", "Please enter your location",backgroundColor: Colors.red,colorText: Colors.white);
      return false;
    }
    if (accreditationController.text.isEmpty) {
      Get.snackbar("Error", "Please enter your accreditation details",backgroundColor: Colors.red,colorText: Colors.white);
      return false;
    }
    if (languagesSpokenController.text.isEmpty) {
      Get.snackbar("Error", "Please enter languages spoken",backgroundColor: Colors.red,colorText: Colors.white);
      return false;
    }
    if (specialtyServiceController.text.isEmpty) {
      Get.snackbar("Error", "Please enter your specialty service",backgroundColor: Colors.red,colorText: Colors.white);
      return false;
    }
    if (yearsAsImamController.text.isEmpty ||
        int.tryParse(yearsAsImamController.text) == null) {
      Get.snackbar("Error", "Please enter valid years as an Imam",backgroundColor: Colors.red,colorText: Colors.white);
      return false;
    }
    return true;
  }

  // Save profile data to Firestore
  Future<void> saveProfileData() async {
    if (!validateForm()) {
      return; // Prevent saving if validation fails
    }
    try {
      int yearsAsImam = int.parse(yearsAsImamController.text);

      await _firestore.collection('imams').doc(userId).update({
        "gender": selectedGender.value,
        "location": locationController.text,
        "accreditation": accreditationController.text,
        "languagesSpoken": languagesSpokenController.text,
        "specialtyService": specialtyServiceController.text,
        "yearsAsImam": yearsAsImam,
        "offersPremaritalConsultations": isPremaritalChecked.value,
        "offersWaliService": isWaliChecked.value,
        "profileStatus": "complete",


      });

      Get.snackbar("Success", "Profile updated successfully.",
          backgroundColor: Colors.green);
      Get.to(ImmamNavigationBar());
    } catch (e, stacktrace) {
      print("Error during profile update: \$e");
      print("Stacktrace: \$stacktrace");
      Get.snackbar(
        "Error",
        "Failed to update profile: \$e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // bool validateForm() {
  //   if (selectedGender.value.isEmpty) {
  //     Get.snackbar("Error", "Please select a gender");
  //     return false;
  //   }
  //   if (locationController.text.isEmpty) {
  //     Get.snackbar("Error", "Please enter your location");
  //     return false;
  //   }
  //   if (accreditationController.text.isEmpty) {
  //     Get.snackbar("Error", "Please enter your accreditation details");
  //     return false;
  //   }
  //   if (languagesSpokenController.text.isEmpty) {
  //     Get.snackbar("Error", "Please enter languages spoken");
  //     return false;
  //   }
  //   if (specialtyServiceController.text.isEmpty) {
  //     Get.snackbar("Error", "Please enter your specialty service");
  //     return false;
  //   }
  //   if (yearsAsImamController.text.isEmpty ||
  //       int.tryParse(yearsAsImamController.text) == null) {
  //     Get.snackbar("Error", "Please enter valid years as an Imam");
  //     return false;
  //   }
  //   return true;
  // }

  // Handle Form Submit
  void handleSubmit() {
    saveProfileData();
  }
}
