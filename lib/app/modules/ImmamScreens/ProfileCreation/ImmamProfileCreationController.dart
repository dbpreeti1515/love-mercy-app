import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/Model/ImmamModel.dart';
import '../../session Management/sessionManagement.dart';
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
      // Upload logic to Firebase Storage goes here, which will set `profileImageUrl` once uploaded
      // e.g., final url = await FirebaseStorage.instance.ref('your-path').putFile(imageFile).getDownloadURL();
      profileImageUrl.value = 'url'; // Replace with actual uploaded URL
      Get.snackbar("Success", "Profile image updated successfully.");
    } catch (e) {
      print("Error uploading profile image: $e");
      Get.snackbar("Error", "Failed to upload profile image.");
    } finally {
      isLoading.value = false; // Stop loading indicator
    }
  }
  // Form fields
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
            loggedInImmamName.value = data['name'] ?? '';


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
    if (selectedGender.value.isEmpty) {
      Get.snackbar("Error", "Please select a gender");
      return false;
    }
    if (locationController.text.isEmpty) {
      Get.snackbar("Error", "Please enter your location");
      return false;
    }
    if (accreditationController.text.isEmpty) {
      Get.snackbar("Error", "Please enter your accreditation details");
      return false;
    }
    if (languagesSpokenController.text.isEmpty) {
      Get.snackbar("Error", "Please enter languages spoken");
      return false;
    }
    if (specialtyServiceController.text.isEmpty) {
      Get.snackbar("Error", "Please enter your specialty service");
      return false;
    }
    if (yearsAsImamController.text.isEmpty || int.tryParse(yearsAsImamController.text) == null) {
      Get.snackbar("Error", "Please enter valid years as an Imam");
      return false;
    }
    return true;
  }

  // Save profile data to Firestore
  Future<void> saveProfileData() async {
    if (validateForm()) {
      try {
        int yearsAsImam = int.parse(yearsAsImamController.text);

        // Update only the fields provided, keeping the rest intact
        await _firestore.collection('imams').doc(userId).update({
          "gender": selectedGender.value,
          "location": locationController.text,
          "accreditation": accreditationController.text,
          "languagesSpoken": languagesSpokenController.text,
          "specialtyService": specialtyServiceController.text,
          "yearsAsImam": yearsAsImam,
          "offersPremaritalConsultations": isPremaritalChecked.value,
          "offersWaliService": isWaliChecked.value,
        });

        Get.snackbar("Success", "Profile updated successfully.", backgroundColor: Colors.green);
        Get.to(ImmamNavigationBar());
      } catch (e, stacktrace) {
        print("Error during profile update: $e");
        print("Stacktrace: $stacktrace");
        Get.snackbar(
          "Error",
          "Failed to update profile: $e",
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  }

  // Handle Form Submit
  void handleSubmit() {
    saveProfileData();
  }
}
