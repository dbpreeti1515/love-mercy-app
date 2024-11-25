import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/homeScreen/views/home_screen_view.dart';
import 'package:intl/intl.dart';
import '../../../navbar.dart';
import '../session Management/sessionManagement.dart';

class EditFemaleSlotController extends GetxController {
  var selectedDate = DateTime.now().obs;
  var selectedTimeZone = ''.obs;
  var timeSlotsByDate = <String, List<String>>{}.obs;

  TextEditingController fromTimeController = TextEditingController();
  TextEditingController toTimeController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var fromTime = DateTime.now().obs;
  var toTime = DateTime.now().obs;
  var isFromTimePickerVisible = false.obs;
  var isToTimePickerVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    dateController.text = DateFormat('MM/dd/yyyy, EEEE').format(selectedDate.value);
    fetchAvailability(); // Fetch availability on initialization
  }

  Future<void> fetchAvailability() async {
    try {
      final SessionManager sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      DocumentSnapshot userDoc = await _firestore.collection('users').doc(userId).get();
      if (userDoc.exists && userDoc.data() != null) {
        final data = userDoc.data() as Map<String, dynamic>;

        if (data['availability'] != null) {
          Map<String, dynamic> availability = data['availability'];
          selectedTimeZone.value = availability['timeZone'] ?? '';

          DateTime today = DateTime.now();
          Map<String, List<String>> validAvailability = {};
          bool hasPastDates = false;

          // Filter to include only today and future dates
          availability.forEach((date, slotData) {
            DateTime slotDate = DateFormat('yyyy-MM-dd').parse(date);
            if (slotDate.isAfter(today) || slotDate.isAtSameMomentAs(today)) {
              validAvailability[date] = List<String>.from(slotData['timeSlots']);
            } else {
              hasPastDates = true; // Flag to indicate there's past data to delete
            }
          });

          // Update timeSlotsByDate to show only valid (today and future) dates
          timeSlotsByDate.assignAll(validAvailability);

          // If past dates are found, update Firebase to remove them
          if (hasPastDates) {
            await saveFilteredAvailability(validAvailability);
          }
        }
      }
    } catch (e) {
      print("Error fetching availability: $e");
    }
  }

  Future<void> saveFilteredAvailability(Map<String, List<String>> validAvailability) async {
    try {
      final SessionManager sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      await _firestore.collection('users').doc(userId).update({
        'availability': validAvailability.map((date, slots) => MapEntry(date, {
          'timeSlots': slots,
          'timeZone': selectedTimeZone.value,
        })),
      });
    } catch (e) {
      print("Error saving filtered availability: $e");
    }
  }
  void toggleFromTimePickerVisibility() {
    isFromTimePickerVisible.value = !isFromTimePickerVisible.value;
    if (isToTimePickerVisible.value) isToTimePickerVisible.value = false;
  }

  void toggleToTimePickerVisibility() {
    isToTimePickerVisible.value = !isToTimePickerVisible.value;
    if (isFromTimePickerVisible.value) isFromTimePickerVisible.value = false;
  }

  void updateFromTime(DateTime time) {
    fromTime.value = time;
  }

  void updateToTime(DateTime time) {
    toTime.value = time;
  }

  void updateSelectedDate(DateTime newDate) {
    selectedDate.value = newDate;
    dateController.text = DateFormat('MM/dd/yyyy, EEEE').format(newDate);
  }

  Future<void> addNewSlot() async {
    // Perform the operation inside the function
    if (toTime.value.isAfter(fromTime.value)) {
      String fromFormatted = DateFormat.jm().format(fromTime.value);
      String toFormatted = DateFormat.jm().format(toTime.value);
      String timeSlot = "$fromFormatted - $toFormatted ${selectedTimeZone.value}";

      String dateKey = DateFormat('yyyy-MM-dd').format(selectedDate.value);

      if (timeSlotsByDate.containsKey(dateKey)) {
        timeSlotsByDate[dateKey]?.add(timeSlot);
      } else {
        timeSlotsByDate[dateKey] = [timeSlot];
      }

      // Update time slots to ensure data consistency
      timeSlotsByDate[dateKey] = timeSlotsByDate[dateKey]!;

      clearFields();
    } else {
      Get.snackbar(
        "Invalid Time Slot",
        "End time must be after start time.",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }

    // Return Future to allow async-await
    return Future.value();
  }


  void clearFields() {
    fromTimeController.clear();
    toTimeController.clear();
    isFromTimePickerVisible.value = false;
    isToTimePickerVisible.value = false;
  }

  void removeTimeSlot(String dateKey, String timeSlot) async {
    // Remove the specified time slot
    timeSlotsByDate[dateKey]?.remove(timeSlot);

    // If there are no slots left on that date, remove the entire date entry
    if (timeSlotsByDate[dateKey]?.isEmpty ?? true) {
      timeSlotsByDate.remove(dateKey);
    } else {
      // Reassign to trigger UI update if there are still slots
      timeSlotsByDate[dateKey] = timeSlotsByDate[dateKey]!;
    }

    // Save changes to Firebase and pass isRemoval as true
    await saveAvailability(isRemoval: true);
  }

  Future<void> saveAvailability({bool isRemoval = false}) async {
    try {
      final SessionManager sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      await _firestore.collection('users').doc(userId).update({
        'availability': timeSlotsByDate.map((date, slots) => MapEntry(date, {
          'timeSlots': slots,
          'timeZone': selectedTimeZone.value,
        })),
      });

      // Show snackbar based on whether it's a removal or an addition/update
      if (isRemoval) {
        Get.snackbar(
          "Slot Removed",
          "The selected time slot was removed successfully.",
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Success",
          "Availability saved successfully.",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to save availability.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      print("Error saving availability: $e");
    }
  }
}
