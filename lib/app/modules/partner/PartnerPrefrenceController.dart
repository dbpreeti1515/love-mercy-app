
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class Partnerprefrencecontroller extends GetxController {
  var occupation = TextEditingController();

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
  RxString selectedEyeColors = ''.obs;
  RxString countryOfResidence = ''.obs;

  // RxString education = ''.obs;

  // Checkbox selections for body types
  RxList<String> selectedBodyTypes = <String>[].obs;
  RxList<String> selectedEyesColor = <String>[].obs;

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
  // New method to clear all preferences to initial defaults
  void clearPreferences() {
    minAgeRange.value = 24.0;
    maxAgeRange.value = 26.0;
    minHeightRange.value = 5.1;
    maxHeightRange.value = 5.4;
    maritalStatus.value = '';
    selectedMaritalStatus.clear();
    educationStatus.value = '';
    selectedEducationStatus.clear();
    haveChildren.value = '';
    selectedEyeColors.value = '';
    countryOfResidence.value = '';
    selectedBodyTypes.clear();
    selectedEyesColor.clear();
    occupation.clear();
  }
}
