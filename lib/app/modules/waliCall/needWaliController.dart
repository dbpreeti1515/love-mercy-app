import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../session Management/sessionManagement.dart';

class waliRequestController extends GetxController {
  var emails = <String>[].obs; // Observable list of emails
  var selectedDate = ''.obs;
  var selectedimmamDate = ''.obs;
  var selectedTimeSlot = ''.obs;
  var availableDates = <String>{}.obs;
  var timeSlots30Mins = <String>[].obs; // Update to RxList<String>
  var timeSlots50Mins = <String>[].obs; // Update to RxList<String>
  var loggedInUserId = ''.obs; // Track the logged-in user ID
  final sessionManager = SessionManager(); // Session manager instance

  List<Map<String, dynamic>> availabilitySlots = [];

  void processAvailabilityData(Map<String, dynamic> imamData) {
    availabilitySlots = List<Map<String, dynamic>>.from(imamData['availability_slots'] ?? []);
    var dateSet = <String>{};

    for (var slot in availabilitySlots) {
      var date = DateFormat('yyyy-MM-dd').format(slot['dateTime'].toDate());
      dateSet.add(date);
    }

    availableDates.value = dateSet;
  }
  void updateTimeSlotsForSelectedDate() {
    if (selectedDate.value.isEmpty) return;

    var selectedSlots = availabilitySlots.where((slot) =>
    DateFormat('yyyy-MM-dd').format(slot['dateTime'].toDate()) == selectedDate.value);

    timeSlots30Mins.value = selectedSlots
        .where((slot) => slot['duration'] == 30)
        .map((slot) => DateFormat('hh:mm a').format(slot['dateTime'].toDate()))
        .toList();

    timeSlots50Mins.value = selectedSlots
        .where((slot) => slot['duration'] == 50)
        .map((slot) => DateFormat('hh:mm a').format(slot['dateTime'].toDate()))
        .toList();
  }
  // Update session selection (30 mins / 50 mins)
  void updateSessionSelection(int index) {
    for (int i = 0; i < isSelected.length; i++) {
      isSelected[i] = i == index;
    }
  }
  var isCalendarVisible = false.obs;

  var isSelected = [true, false].obs;
  // Get logged-in user ID from session
  @override
  void onInit() {
    super.onInit();
    getUserSession(); // Load user session on controller initialization
  }
  Future<void> getUserSession() async {
    try {
      final session = await sessionManager.getUserSession();
      loggedInUserId.value = session['userId'] ?? '';
    } catch (e) {
      print("Error retrieving user session: $e");
      Get.snackbar("Error", "Failed to retrieve user session.");
    }
  }

  // Function to pick a date and validate age
  Future<void> pickDateOfBirth(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900), // Set a reasonable first date
      lastDate: DateTime.now(),
    );


  }
  // Save subscription details to Firebase
  Future<void> saveSubscriptionDetails(int amount, Map<String, dynamic> imamData) async {
    final userId = loggedInUserId.value;
    final selectedDate = this.selectedDate.value;
    final selectedTimeSlot = this.selectedTimeSlot.value;
    // final timeZone = DateTime.now().timeZoneName;
    final duration = isSelected[0] ? 30 : 50;

    // Imam details
    final imamId = imamData['uid'] ?? 'unknown';
    final imamName = imamData['name'] ?? 'Unknown Imam';
    final imamTimezone = imamData['timeZone'] ??"Unknown";
    print(imamData);
    print([imamId,imamTimezone,imamName]);

    final subscriptionDetails = {
      'date': selectedDate,
      'timeSlot': selectedTimeSlot,
      'timeZone': imamTimezone,
      'duration': duration,
      'amount': amount,
      'imamId': imamId,
      'imamName': imamName,
      'timestamp': FieldValue.serverTimestamp(),
    };

    // Update the user's document with the subscription details
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .update({
        'subscription': subscriptionDetails,
      });
      Get.snackbar("Success", "Subscription details saved successfully.", backgroundColor: Colors.green,colorText: Colors.white);
    } catch (e) {
      print("Error saving subscription details: $e");
      Get.snackbar("Error", "Failed to save subscription details. Please try again.", backgroundColor: Colors.red,colorText: Colors.white);
    }
  }
  // Function to add email to the list
  void addEmail(String email) {
    if (email.isNotEmpty && !emails.contains(email)) {
      emails.add(email);
    }
  }

  // Function to remove email from the list
  void removeEmail(String email) {
    emails.remove(email);
  }
  // Toggle calendar visibility
  void toggleCalendarVisibility() {
    isCalendarVisible.value = !isCalendarVisible.value;
  }



}