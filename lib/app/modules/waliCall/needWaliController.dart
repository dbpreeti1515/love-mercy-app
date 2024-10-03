import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class waliRequestController extends GetxController {
  var emails = <String>[].obs; // Observable list of emails
  var selectedDate = ''.obs;
  var selectedimmamDate = ''.obs;
  var selectedTimeSlot = ''.obs;
  var timeSlots30Mins = ['04:00 PM EST', '05:00 PM EST', '06:00 PM EST'];
  var timeSlots50Mins = ['04:30 PM EST', '05:30 PM EST', '06:30 PM EST'];

  // Update session selection (30 mins / 50 mins)
  void updateSessionSelection(int index) {
    for (int i = 0; i < isSelected.length; i++) {
      isSelected[i] = i == index;
    }
  }
  var isCalendarVisible = false.obs;

  var isSelected = [true, false].obs;

  // Function to pick a date and validate age
  Future<void> pickDateOfBirth(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900), // Set a reasonable first date
      lastDate: DateTime.now(),
    );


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