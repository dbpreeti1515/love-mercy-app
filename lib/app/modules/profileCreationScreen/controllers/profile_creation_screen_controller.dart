import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ProfileCreationScreenController extends GetxController {
  //TODO: Implement ProfileCreationScreenController
  var selectedLabel = "".obs;
  var ReligiousselectedLabel = "".obs;
  var Smokingselected = "".obs;
  var countryOfResidence = ''.obs;
  var countryOfBirth = ''.obs;
  var citizenship = ''.obs;


  var selectedMaritalStatus = Rxn<String>();
  var maritalStatus = Rxn<String>();
  var ethnicity = TextEditingController();
  var numberOfChildren = Rxn<String>();
  var eyeColor = Rxn<String>();

  var education = Rxn<String>();
  var occupation = TextEditingController();
  var religiousObservance = Rxn<String>();
  var dailyPrayers = Rxn<String>();
  var bodyType = Rxn<String>();
  var smokingStatus = Rxn<String>();

  var height = TextEditingController();
  var heightUnit = Rxn<String>();
  var weight = TextEditingController();
  var weightUnit = Rxn<String>();

  void religiousselectLabel(String label) {
    ReligiousselectedLabel.value = label;
    print("Selected: $label");
  }
  void smokingstatus(String label) {
    Smokingselected.value = label;
    print("Selected: $label");
  }
  var hobbies = TextEditingController();
  var personalSummary = TextEditingController();
  var partnerPreferences = TextEditingController();

  // For Checkboxes
  var isTermsAccepted = false.obs;
  var isWaliAgreementChecked = false.obs;

  // Function to handle submit action

  final List<DropdownMenuItem<String>> maritalStatusItems = [
    DropdownMenuItem(child: Text("Single"), value: "Single"),
    DropdownMenuItem(child: Text("Married"), value: "Married"),
    DropdownMenuItem(child: Text("Divorced"), value: "Divorced"),
    DropdownMenuItem(child: Text("Separated"), value: "Separated"),
  ];

  final List<DropdownMenuItem<String>> numberOfChildrenItems = [
    DropdownMenuItem(child: Text("None"), value: "None"),
    DropdownMenuItem(child: Text("1"), value: "1"),
    DropdownMenuItem(child: Text("2"), value: "2"),
    DropdownMenuItem(child: Text("3+"), value: "3+"),
  ];

  final List<DropdownMenuItem<String>> eyeColorItems = [
    DropdownMenuItem(child: Text("Blue"), value: "Blue"),
    DropdownMenuItem(child: Text("Brown"), value: "Brown"),
    DropdownMenuItem(child: Text("Green"), value: "Green"),
    DropdownMenuItem(child: Text("Hazel"), value: "Hazel"),
  ];
  void selectCountryOfResidence(String selectedCountry) {
    countryOfResidence.value = selectedCountry; // Updates the country of residence
  }

  void selectCountryOfBirth(String selectedCountry) {
    countryOfBirth.value = selectedCountry; // Updates the country of birth
  }

  void selectCitizenship(String selectedCountry) {
    citizenship.value = selectedCountry; // Updates the citizenship
  }
  final List<DropdownMenuItem<String>> countryItems = [
    DropdownMenuItem(child: Text("USA"), value: "USA"),
    DropdownMenuItem(child: Text("Canada"), value: "Canada"),
    DropdownMenuItem(child: Text("India"), value: "India"),
    DropdownMenuItem(child: Text("Germany"), value: "Germany"),
  ];
  final List<DropdownMenuItem<String>> educationItems = [
    DropdownMenuItem(child: Text("High School"), value: "High School"),
    DropdownMenuItem(child: Text("Bachelor's Degree"), value: "Bachelor's Degree"),
    DropdownMenuItem(child: Text("Master's Degree"), value: "Master's Degree"),
    DropdownMenuItem(child: Text("PhD"), value: "PhD"),
  ];

  final List<DropdownMenuItem<String>> religiousObservanceItems = [
    DropdownMenuItem(child: Text("Strict"), value: "Strict"),
    DropdownMenuItem(child: Text("Moderate"), value: "Moderate"),
    DropdownMenuItem(child: Text("Occasional"), value: "Occasional"),
  ];

  final List<DropdownMenuItem<String>> heightUnitItems = [
    DropdownMenuItem(child: Text("Feet"), value: "Feet"),
    DropdownMenuItem(child: Text("Inches"), value: "Inches"),
    DropdownMenuItem(child: Text("Cm"), value: "Cm"),
  ];

  final List<DropdownMenuItem<String>> weightUnitItems = [
    DropdownMenuItem(child: Text("Kgs"), value: "Kgs"),
    DropdownMenuItem(child: Text("Lbs"), value: "Lbs"),
  ];

  final List<DropdownMenuItem<String>> bodyTypeItems = [
    DropdownMenuItem(child: Text("Slim"), value: "Slim"),
    DropdownMenuItem(child: Text("Athletic"), value: "Athletic"),
    DropdownMenuItem(child: Text("Average"), value: "Average"),
    DropdownMenuItem(child: Text("Heavy"), value: "Heavy"),
  ];
  // Function to print selected value
  void printSelected(String? value) {
    print("Selected Value: $value");
  }
  void selectMaritalStatus(String? status) {
    if (status != null) {
      selectedMaritalStatus.value = status;
      print("Selected Marital Status: $status"); // Print selected value
    }
  }
  void selectLabel(String label) {
    selectedLabel.value = label;
    print("Selected: $label");
  }

  // RxString to store the selected gender
  var selectedGender = ''.obs;

  // Function to select gender
  void selectGender(String gender) {
    selectedGender.value = gender;
    print("Selected Gender: $gender");
  }

  // Variable to store the selected date
  var selectedDate = ''.obs;

  // Function to pick a date and validate age
  Future<void> pickDateOfBirth(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900), // Set a reasonable first date
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      int age = _calculateAge(pickedDate);
      if (age >= 18) {
        selectedDate.value = DateFormat('MM/dd/yyyy').format(pickedDate);
      } else {
        // Show a message if the age is less than 18
        Get.snackbar(
          "Invalid Age",
          "You must be 18+ years old.",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  }

  // Function to calculate age from the selected date
  int _calculateAge(DateTime birthDate) {
    DateTime today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month || (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }
  bool validateForm() {
    if (hobbies.text.isEmpty) {
      Get.snackbar("Error", "Hobbies cannot be empty");
      return false;
    }
    if (personalSummary.text.isEmpty) {
      Get.snackbar("Error", "Personal Summary cannot be empty");
      return false;
    }
    if (partnerPreferences.text.isEmpty) {
      Get.snackbar("Error", "Partner Preferences cannot be empty");
      return false;
    }
    if (!isTermsAccepted.value) {
      Get.snackbar("Error", "You must accept the terms and conditions");
      return false;
    }
    return true;
  }

  // Function to handle submit action
  void handleSubmit() {
    if (validateForm()) {
      // Collect all form data into a list
      List<String> formData = [
        "Hobbies: ${hobbies.text}",
        "Personal Summary: ${personalSummary.text}",
        "Partner Preferences: ${partnerPreferences.text}",
        "Marital Status: ${selectedMaritalStatus.value ?? "Not selected"}",
        "Number of Children: ${numberOfChildren.value ?? "Not selected"}",
        "Eye Color: ${eyeColor.value ?? "Not selected"}",
        "Citizenship: ${citizenship.value ?? "Not selected"}",
        "Country of Birth: ${countryOfBirth.value ?? "Not selected"}",
        "Country of Residence: ${countryOfResidence.value ?? "Not selected"}",
        "Education: ${education.value ?? "Not selected"}",
        "Occupation: ${occupation.text}",
        "Religious Observance: ${religiousObservance.value ?? "Not selected"}",
        "Daily Prayers: ${ReligiousselectedLabel.value}",
        "Body Type: ${bodyType.value ?? "Not selected"}",
        "Smoking Status: ${Smokingselected.value}",
        "Height: ${height.text} ${heightUnit.value ?? "Unit not selected"}",
        "Weight: ${weight.text} ${weightUnit.value ?? "Unit not selected"}",
        "Terms Accepted: ${isTermsAccepted.value}",
        "Wali Agreement: ${isWaliAgreementChecked.value}",
      ];

      // Print form data
      print("Form Submitted: ");
      for (var data in formData) {
        print(data);
      }

      final count = 0.obs;
      @override
      void onInit() {
        super.onInit();
      }

      @override
      void onReady() {
        super.onReady();
      }

      @override
      void onClose() {
        super.onClose();
      }

      void increment() => count.value++;
    }
  }}
