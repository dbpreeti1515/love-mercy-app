import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ImmamProfileController extends GetxController {
  var selectedGender = ''.obs;
  var isPremaritalChecked = false.obs;
  var isWaliChecked = false.obs;

  // Form Text Controllers
  TextEditingController locationController = TextEditingController();
  TextEditingController accreditationController = TextEditingController();
  TextEditingController languagesSpokenController = TextEditingController();
  TextEditingController specialtyServiceController = TextEditingController();
  TextEditingController yearsAsImamController = TextEditingController();

  // Select Gender
  void selectGender(String gender) {
    selectedGender.value = gender;
  }

  // Handle Form Submit
  void handleSubmit() {
    // Collect data for form submission
    var profileData = {
      'gender': selectedGender.value,
      'location': locationController.text,
      'accreditation': accreditationController.text,
      'languages': languagesSpokenController.text,
      'specialtyService': specialtyServiceController.text,
      'yearsAsImam': yearsAsImamController.text,
      'servicesOffered': {
        'premaritalConsultations': isPremaritalChecked.value,
        'wali': isWaliChecked.value,
      }
    };

    print(profileData);

    // Validate and submit the form here
    Get.snackbar('Profile Submitted', 'Your profile has been successfully submitted.');
  }
}
