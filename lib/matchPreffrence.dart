import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MatchPreferencesController extends GetxController {
  // Age Range
  RxDouble minAgeRange = 24.0.obs;
  RxDouble maxAgeRange = 26.0.obs;

  // Height Range
  RxDouble minHeightRange = 5.1.obs; // Example: 5'1"
  RxDouble maxHeightRange = 5.4.obs; // Example: 5'4"

  // Dropdown selections
  RxString maritalStatus = ''.obs;
  RxList<String> selectedMaritalStatus = <String>[].obs;
  RxString educationStatus = ''.obs;
  RxList<String> selectedEducationStatus = <String>[].obs;

  RxString haveChildren = ''.obs;
  RxString occupation = ''.obs;
  RxString selectedEyeColors = ''.obs;
  RxString countryOfResidence = ''.obs;
  // RxString education = ''.obs;

  // Checkbox selections for body types
  RxList<String> selectedBodyTypes = <String>[].obs;

  // Function to update Age Range values
  void updateAgeRange(double min, double max) {
    minAgeRange.value = min;
    maxAgeRange.value = max;
  }

  // Function to update Height Range values
  void updateHeightRange(double min, double max) {
    minHeightRange.value = min;
    maxHeightRange.value = max;
  }


  // Function to save preferences (placeholder for actual logic)
  void savePreferences() {
    // Logic to save the preferences (you can send this data to a server or database)
    print('Preferences Saved');
    print('Age Range: ${minAgeRange.value} - ${maxAgeRange.value}');
    print('Height Range: ${minHeightRange.value} - ${maxHeightRange.value}');
    print('Marital Status: ${maritalStatus.value}');
    print('Have Children: ${haveChildren.value}');
    print('Country: ${countryOfResidence.value}');
    print('Education: ${ educationStatus.value}');
    print('Occupation: ${occupation.value}');
    print('Body Types: ${selectedBodyTypes.toString()}');
    print('Eye Colors: ${selectedEyeColors.toString()}');
  }
  void clearPreferences() {
    minAgeRange.value = 24.0;
    maxAgeRange.value = 26.0;
    minHeightRange.value = 5.1;
    maxHeightRange.value = 5.4;
    maritalStatus.value = '';
    selectedMaritalStatus.clear();
    selectedMaritalStatus.refresh(); // Manually refresh RxList

    educationStatus.value = '';
    selectedEducationStatus.clear();
    selectedEducationStatus.refresh(); // Manually refresh RxList

    haveChildren.value = '';
    selectedEyeColors.value = '';
    countryOfResidence.value = '';
    selectedBodyTypes.clear();
    selectedBodyTypes.refresh(); // Manually refresh RxList

    occupation.value = "";
  }

}
