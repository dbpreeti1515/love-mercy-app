import 'package:get/get.dart';
import 'package:flutter/material.dart';

class MatchPreferencesController extends GetxController {
  // Age Range
  RxDouble minAgeRange = 24.0.obs;
  RxDouble maxAgeRange = 35.0.obs;

  // Height Range
  RxDouble minHeightRange = 5.1.obs; // Example: 5'1"
  RxDouble maxHeightRange = 5.9.obs; // Example: 5'9"

  // Dropdown selections
  RxString maritalStatus = ''.obs;
  RxString haveChildren = ''.obs;
  RxString country = ''.obs;
  RxString education = ''.obs;

  // Occupation field
  TextEditingController occupation = TextEditingController();

  // Checkbox selections
  RxList<String> selectedBodyTypes = <String>[].obs;
  RxList<String> selectedEyeColors = <String>[].obs;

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
    print('Country: ${country.value}');
    print('Education: ${education.value}');
    print('Occupation: ${occupation.text}');
    print('Body Types: ${selectedBodyTypes.toString()}');
    print('Eye Colors: ${selectedEyeColors.toString()}');
  }
}
