import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inloveandmercy/navbar.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../utils/AppImages.dart';
import '../views/avtarSelection.dart';

class ProfileCreationScreenController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Store userId and userType from arguments
  var profileCompletionPercentage = 0.0.obs; // Observable for percentage
  var hijabStatus = "".obs;
  var selectedTimeZone = ''.obs;
  void selectHijabStatus(String status) {
    hijabStatus.value = status;
  }

  late String userId;
  late String userType;
  final ImagePicker _picker = ImagePicker();
  XFile? _profileImage;
  String? _profileImageUrl;
  @override
  void onInit() {
    super.onInit();
    // Retrieve userId and userType from arguments
    userId = Get.arguments['userId'] ?? '';
    userType = Get.arguments['userType'] ?? 'user';
    isLoading.value = true; // Start loading
    fetchDataAndPopulateFields(); // Fetch data
    print("User ID: $userId, User Type: $userType"); // Debugging line
  }
  var isLoading = true.obs;

  var selectedLabel = "".obs;
  var ReligiousselectedLabel = "".obs;
  var smokingselected = "".obs;
  var countryOfResidence = ''.obs;
  var countryOfBirth = ''.obs;
  var citizenship = ''.obs;
  var maritalStatus = Rxn<String>();
  var numberOfChildren = Rxn<String>();
  var eyeColor = Rxn<String>();
  var education = Rxn<String>();
  var occupation = TextEditingController();
  var ethnicity = TextEditingController();
  var name = TextEditingController();
  var religiousObservance = Rxn<String>();
  var bodyType = Rxn<String>();
  var height = TextEditingController();
  var heightUnit = Rxn<String>();
  var selectedGender = ''.obs;
  // var hobbies = TextEditingController();
  var personalSummary = TextEditingController();
  var partnerPreferences = TextEditingController();
  var isTermsAccepted = false.obs;
  var isWaliAgreementChecked = false.obs;
  var selectedDate = ''.obs;
  var hobby = <String>[].obs; // Observable list of emails
  TextEditingController hobbies = TextEditingController();
  RxList<String> selectedHobbies = <String>[].obs;
  RxList<String> filteredHobbies = <String>[].obs;
  var govtIdImageUrl = Rxn<String>(); // Observable for govtIdImageUrl
  var selfieUrl = Rxn<String>(); // Observable for selfieUrl
  var userAvtarUrl = Rxn<String>(); // Observable for selfieUrl

  // Predefined list of hobbies with icons
  // Predefined list of hobbies with icons
  final Map<String, String> allHobbies = {
    // "Dancing": Icons.,
    "Drawing": Appimages.drawing,
    "Gardening": Appimages.gardening,
    "Reading": Appimages.reading,
    "Photography": Appimages.photography,
    "Cooking": Appimages.cooking,
    "Skin Care": Appimages.skincare,
    "Yoga": Appimages.yoga,
    "Traveling": Appimages.travelling,
    "Shopping": Appimages.shopping,
    "Board Games": Appimages.boardgame,
    "Video Games": Appimages.videogame,
    "Card Game" : Appimages.card,
    "Long Drive" : Appimages.longdrive,
    "Music" : Appimages.music,
    "Trading" : Appimages.trading,
    "Writing" : Appimages.writting,
  };

  void filterHobbies(String input) {
    if (input.isEmpty) {
      filteredHobbies.clear();
    } else {
      filteredHobbies.value = allHobbies.keys
          .where((hobby) => hobby.toLowerCase().contains(input.toLowerCase()) && !selectedHobbies.contains(hobby))
          .toList();
    }
  }

  void addHobby(String hobby) {
    if (!selectedHobbies.contains(hobby)) {
      selectedHobbies.add(hobby);
      hobbies.clear();
      filteredHobbies.clear();
    }
  }

  void removeHobby(String hobby) {
    selectedHobbies.remove(hobby);
  }
   final List<DropdownMenuItem<String>> feetItems =
  List.generate(8, (index) => DropdownMenuItem(
    child: Text("${index + 1} Feet"),
    value: "${index + 1}",
  ));

  // Dropdown items for Inches (0 to 11 inches)
  final List<DropdownMenuItem<String>> inchesItems =
  List.generate(12, (index) => DropdownMenuItem(
    child: Text("$index Inches"),
    value: "$index",
  ));
  // Selected values for Feet and Inches
  RxString selectedFeet = "5".obs; // Default 5 feet
  RxString selectedInches = "0".obs; // Default 0 inches

  // Method to get full height string
  String getFullHeight() {
    return "${selectedFeet.value} feet ${selectedInches.value} inches";
  }

  // Dropdown menu items (unchanged)
  final List<DropdownMenuItem<String>> maritalStatusItems = [
    DropdownMenuItem(child: Text("Single"), value: "Single"),
    DropdownMenuItem(child: Text("Married"), value: "Married"),
    DropdownMenuItem(child: Text("Divorced"), value: "Divorced"),
    DropdownMenuItem(child: Text("Separated"), value: "Separated"),
    DropdownMenuItem(child: Text("Widowed"), value: "Widowed"),
  ];

  final List<DropdownMenuItem<String>> numberOfChildrenItems = [
    DropdownMenuItem(child: Text("None"), value: "None"),
    DropdownMenuItem(child: Text("1"), value: "1"),
    DropdownMenuItem(child: Text("2"), value: "2"),
    DropdownMenuItem(child: Text("3"), value: "3"),
    DropdownMenuItem(child: Text("4"), value: "4"),
    DropdownMenuItem(child: Text("5"), value: "5"),
    DropdownMenuItem(child: Text("6+"), value: "6+"),
  ];

  final List<DropdownMenuItem<String>> eyeColorItems = [
    DropdownMenuItem(child: Text("Blue"), value: "Blue"),
    DropdownMenuItem(child: Text("Brown"), value: "Brown"),
    DropdownMenuItem(child: Text("Green"), value: "Green"),
    DropdownMenuItem(child: Text("Hazel"), value: "Hazel"),
  ];

  final List<DropdownMenuItem<String>> educationItems = [
    DropdownMenuItem(child: Text("High School"), value: "High School"),
    DropdownMenuItem(child: Text("Some College"), value: "Some College"),
    DropdownMenuItem(child: Text("Specialty/Technical Training"), value: "Specialty/Technical Training"),
    DropdownMenuItem(child: Text("Associate’s"), value: "Associate’s"),
    DropdownMenuItem(child: Text("Bachelor’s"), value: "Bachelor’s"),
    DropdownMenuItem(child: Text("Master’s"), value: "Master’s"),
    DropdownMenuItem(child: Text("PhD"), value: "P  ccmz.m cz x/ cxn /aVN  hD"),
    DropdownMenuItem(child: Text("MD"), value: "MD"),
  ];


  final List<DropdownMenuItem<String>> religiousObservanceItems = [
    DropdownMenuItem(child: Text("Very practicing"), value: "Very practicing"),
    DropdownMenuItem(child: Text("Moderately practicing"), value: "Moderately practicing"),
    DropdownMenuItem(child: Text("Working on it"), value: "Working on it"),
  ];

  final List<DropdownMenuItem<String>> heightUnitItems = [
    DropdownMenuItem(child: Text("Feet"), value: "Feet"),
    DropdownMenuItem(child: Text("Inches"), value: "Inches"),
    DropdownMenuItem(child: Text("Cm"), value: "Cm"),
  ];

  final List<DropdownMenuItem<String>> bodyTypeItems = [
    DropdownMenuItem(child: Text("Petite"), value: "Petite"),
    DropdownMenuItem(child: Text("Slim to thin"), value: "Slim to thin"),
    DropdownMenuItem(child: Text("Thin to medium"), value: "Thin to medium"),
    DropdownMenuItem(child: Text("Medium to curvy"), value: "Medium to curvy"),
    DropdownMenuItem(child: Text("Curvy plus"), value: "Curvy plus"),
  ];

  // Profile data selection methods (unchanged)
  void selectLabel(String label) {
    selectedLabel.value = label;
  }
  void addEmail(String email) {
    if (email.isNotEmpty && !hobby.contains(email)) {
      hobby.add(email);
    }
  }

  // Function to remove email from the list
  void removeEmail(String email) {
    hobby.remove(email);
  }
  void selectGender(String gender) {
    selectedGender.value = gender;
  }

  void selectCountryOfResidence(String selectedCountry) {
    countryOfResidence.value = selectedCountry;
  }

  void selectCountryOfBirth(String selectedCountry) {
    countryOfBirth.value = selectedCountry;
  }

  void selectCitizenship(String selectedCountry) {
    citizenship.value = selectedCountry;
  }

  void religiousselectLabel(String label) {
    ReligiousselectedLabel.value = label;
  }

  void smokingstatus(String status) {
    smokingselected.value = status;
  }

  Future<void> pickDateOfBirth(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null && _calculateAge(pickedDate) >= 18) {
      selectedDate.value = DateFormat('MM/dd/yyyy').format(pickedDate);
    } else {
      Get.snackbar("Invalid Age", "You must be 18+ years old.", snackPosition: SnackPosition.BOTTOM,backgroundColor: Colors.red,
        colorText: Colors.white
      );
    }
  }

  int _calculateAge(DateTime birthDate) {
    DateTime today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month || (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  // bool validateForm() {
  //   if ( personalSummary.text.isEmpty || partnerPreferences.text.isEmpty) {
  //     Get.snackbar("Error", "Please complete all required fields",backgroundColor: Colors.red,colorText: Colors.white);
  //     return false;
  //   }
  //   return true;
  // }
  Future<void> fetchDataAndPopulateFields() async {
    try {
      final docSnapshot = await _firestore.collection(userType == "imam" ? 'imams' : 'users').doc(userId).get();
      calculateProfileCompletion(); // Update percentage after fetching data

      if (docSnapshot.exists) {
        final data = docSnapshot.data();
        if (data != null) {
          selectedLabel.value = data['selectedLabel'] ?? '';
          ReligiousselectedLabel.value = data['religiousLevel'] ?? '';
          smokingselected.value = data['smokingStatus'] ?? '';
          countryOfResidence.value = data['countryOfResidence'] ?? '';
          countryOfBirth.value = data['countryOfBirth'] ?? '';
          citizenship.value = data['citizenship'] ?? '';
          maritalStatus.value = data['maritalStatus'] ?? 'Single';
          numberOfChildren.value = data['numberOfChildren'] ?? '';
          eyeColor.value = data['eyeColor'] ?? '';
          education.value = data['education'] ?? '';
          occupation.text = data['occupation'] ?? '';
          ethnicity.text = data['ethnicity'] ?? '';
          name.text = data['name'] ?? '';
          religiousObservance.value = data['religiousObservance'] ?? '';
          bodyType.value = data['bodyType'] ?? '';
          if (data['height'] != null) {
            String heightString = data['height']; // Example: "5 feet 7 inches"
            List<String> parts = heightString.split(" ");
            if (parts.length >= 4) { // Ensure the string contains enough parts
              selectedFeet.value = parts[0];  // First part is feet (e.g., "5")
              selectedInches.value = parts[2]; // Third part is inches (e.g., "7")
            }
          }

          heightUnit.value = data['heightUnit'] ?? 'Feet';
          // hobbies.text = data['hobbies'] ?? '';
          personalSummary.text = data['personalSummary'] ?? '';
          partnerPreferences.text = data['partnerPreferences'] ?? '';
          isTermsAccepted.value = data['isTermsAccepted'] ?? false;
          isWaliAgreementChecked.value = data['isWaliAgreementChecked'] ?? false;
          selectedGender.value = data['gender'] ?? '';
          selectedDate.value = data['dateOfBirth'] ?? '';
          hijabStatus.value = data['hijabStatus'] ?? ''; // Fetch hijabStatus
          govtIdImageUrl.value = data['govtIdImageUrl'];
          selfieUrl.value = data['selfieUrl'];
          userAvtarUrl.value = data['userAvtarUrl']??"";
          selectedTimeZone.value = data['femaleTimeZone']??"";


          selectedHobbies.value = List<String>.from(data['selectedHobbies'] ?? []);
        }
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch data: $e",backgroundColor: Colors.red,colorText: Colors.white);
    } finally {
      isLoading.value = false; // Stop loading after data is fetched
    }
  }

  // Submit form to Firestore using userId

  // New method to calculate profile completion percentage
  void calculateProfileCompletion() {
    int totalFields = 16; // Update with the actual number of profile fields
    int filledFields = 0;

    // Check if each field is filled
    if (selectedLabel.value.isNotEmpty) filledFields++;
    if (ReligiousselectedLabel.value.isNotEmpty) filledFields++;
    if (smokingselected.value.isNotEmpty) filledFields++;
    if (countryOfResidence.value.isNotEmpty) filledFields++;
    if (countryOfBirth.value.isNotEmpty) filledFields++;
    if (citizenship.value.isNotEmpty) filledFields++;
    if (maritalStatus.value != null) filledFields++;
    if (numberOfChildren.value != null) filledFields++;
    if (eyeColor.value != null) filledFields++;
    if (education.value != null) filledFields++;
    if (occupation.text.isNotEmpty) filledFields++;
    if (religiousObservance.value != null) filledFields++;
    if (bodyType.value != null) filledFields++;
    if (height.text.isNotEmpty) filledFields++;
    if (heightUnit.value != null) filledFields++;
    if (personalSummary.text.isNotEmpty) filledFields++;
    if (selectedHobbies.isNotEmpty) filledFields++;
    if (partnerPreferences.text.isNotEmpty) filledFields++;

    // Calculate percentage
    profileCompletionPercentage.value = (filledFields / totalFields) * 100;
  }


  Future<void> handleSubmit() async {
    // Perform validation before submitting the form
    if (name.text.isEmpty) {
      Get.snackbar("Error", "Name is required.", backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    if (selectedLabel.value.isEmpty) {
      Get.snackbar("Error", "Profile for is required.", backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    if (selectedGender.value.isEmpty) {
      Get.snackbar("Error", "Gender selection is required.", backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    if (selectedDate.value.isEmpty) {
      Get.snackbar("Error", "Date of Birth is required.", backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    if (personalSummary.text.isEmpty) {
      Get.snackbar("Error", "Personal Summary is required.", backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    if (partnerPreferences.text.isEmpty) {
      Get.snackbar("Error", "Partner Preferences are required.", backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    if (!isTermsAccepted.value) {
      Get.snackbar(
        "Terms & Conditions",
        "You must agree to the Terms & Conditions to proceed.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    if (selectedGender.value == "Female" && hijabStatus.value.isEmpty) {
      Get.snackbar(
        "Hijab Status",
        "Please select your hijab status.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    if (selectedGender.value == "Female" && selectedTimeZone.value.isEmpty) {
      Get.snackbar(
        "Timezone Not Selected",
        "Please select your Timezone",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (selectedGender.value == "Female" && !isWaliAgreementChecked.value) {
      Get.snackbar(
        "Wali Agreement",
        "You must agree to have a Wali during video calls to proceed.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // If all validations pass, proceed with submission
    isLoading.value = true;
    try {
      calculateProfileCompletion();
      Map<String, dynamic> profileData = {
        "profileFor": selectedLabel.value,
        "dailyPrayer": ReligiousselectedLabel.value,
        "smokingStatus": smokingselected.value,
        "countryOfResidence": countryOfResidence.value,
        "countryOfBirth": countryOfBirth.value,
        "citizenship": citizenship.value,
        "maritalStatus": maritalStatus.value,
        "numberOfChildren": numberOfChildren.value,
        "eyeColor": eyeColor.value,
        "education": education.value,
        "occupation": occupation.text,
        "ethnicity": ethnicity.text,
        "name": name.text,
        "religiousObservance": religiousObservance.value,
        "bodyType": bodyType.value,
        "height": getFullHeight(),
        "heightUnit": heightUnit.value,
        "selectedHobbies": selectedHobbies.toList(),
        "personalSummary": personalSummary.text,
        "partnerPreferences": partnerPreferences.text,
        "isTermsAccepted": isTermsAccepted.value,
        "isWaliAgreementChecked": isWaliAgreementChecked.value,
        "gender": selectedGender.value,
        "dateOfBirth": selectedDate.value,
        "profileCompletionPercentage": profileCompletionPercentage.value,
        "hijabStatus": selectedGender.value == "Female" ? hijabStatus.value : null,

        "profileStatus": "complete",
        'femaleTimeZone': selectedTimeZone.value,
      };

      await _firestore.collection(userType == "imam" ? 'imams' : 'users').doc(userId).update(profileData);

      Get.snackbar("Success", "Profile saved successfully", backgroundColor: Colors.green, colorText: Colors.white);
// Save profile completion status as a tag in SharedPreferences
      if (userAvtarUrl.value == null || userAvtarUrl.value!.isEmpty) {
        // Redirect to avatar selection page if the avatar is missing
        Get.to(Avtarselection(userGender: selectedGender.value,));
      } else if (govtIdImageUrl.value == null || selfieUrl.value == null) {
        // Redirect to identity verification if either of these is missing
        Get.toNamed("/verify-youridentity-screen");
      } else {
        // Redirect to dashboard if everything is complete
        Get.offAll(() => CustomNavigationBar());
      }




      // Get.to(CustomNavigationBar());
    } catch (e) {
      Get.snackbar("Error", "Failed to save profile: $e", backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
