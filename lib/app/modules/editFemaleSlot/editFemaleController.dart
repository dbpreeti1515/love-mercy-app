import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../navbar.dart';
import '../session_Management/sessionManagement.dart';

class EditFemaleSlotController extends GetxController {
  var selectedDate = DateTime.now().obs;
  var selectedTimeZone = ''.obs;
  var timeSlotsByDate = <String, List<String>>{}.obs;

  var selectedFromTime = ''.obs;
  var selectedToTime = ''.obs;
  var setFromTime = ''.obs;
  var setToTime = ''.obs;

  TextEditingController dateController = TextEditingController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<String> availableTimes = List.generate(
    24 * 2,
        (index) => DateFormat.jm().format(
      DateTime(2023, 1, 1, index ~/ 2, (index % 2) * 30),
    ),
  );

  @override
  void onInit() {
    super.onInit();
    dateController.text = DateFormat('MM/dd/yyyy, EEEE').format(selectedDate.value);
    fetchAvailability();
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
          DateTime today = DateTime.now();
          DateTime todayDateOnly = DateTime(today.year, today.month, today.day);

          Map<String, List<String>> validAvailability = {};
          bool hasPastDates = false;

          availability.forEach((date, slotData) {
            DateTime slotDate = DateFormat('yyyy-MM-dd').parse(date);

            if (slotDate.isAfter(todayDateOnly) || slotDate.isAtSameMomentAs(todayDateOnly)) {
              validAvailability[date] = List<String>.from(slotData['timeSlots']);

              if (date == DateFormat('yyyy-MM-dd').format(selectedDate.value)) {
                selectedTimeZone.value = slotData['timeZone'] ?? '';
              }
            } else {
              hasPastDates = true;
            }
          });
          timeSlotsByDate.assignAll(validAvailability);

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

  void updateSelectedDate(DateTime newDate) {
    selectedDate.value = newDate;
    dateController.text = DateFormat('MM/dd/yyyy, EEEE').format(newDate);
  }

  void updateFromTime(String time) {
    selectedFromTime.value = time;
    setFromTime.value = DateFormat.jm().format(DateFormat("h:mm a").parse(time));
  }

  void updateToTime(String time) {
    selectedToTime.value = time;
    setToTime.value = DateFormat.jm().format(DateFormat("h:mm a").parse(time));
  }

  Future<bool> addNewSlot() async {
    if (selectedFromTime.value.isEmpty || selectedToTime.value.isEmpty) {
      Get.snackbar("Error", "Please select both From and To time",
          backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }

    String timeSlot = "${setFromTime.value} - ${setToTime.value} ${selectedTimeZone.value}";
    String dateKey = DateFormat('yyyy-MM-dd').format(selectedDate.value);

    if (timeSlotsByDate.containsKey(dateKey)) {
      timeSlotsByDate[dateKey]?.add(timeSlot);
    } else {
      timeSlotsByDate[dateKey] = [timeSlot];
    }

    await saveAvailability();

    // Show the snackbar only once
    // Get.snackbar(
    //   "Success",
    //   "Availability saved successfully.",
    //   backgroundColor: Colors.green,
    //   colorText: Colors.white,
    // );

    clearFields();
    return true;
  }


  void clearFields() {
    selectedFromTime.value = '';
    selectedToTime.value = '';
    setFromTime.value = '';
    setToTime.value = '';
  }

  void removeTimeSlot(String dateKey, String timeSlot) async {
    timeSlotsByDate[dateKey]?.remove(timeSlot);

    if (timeSlotsByDate[dateKey]?.isEmpty ?? true) {
      timeSlotsByDate.remove(dateKey);
    } else {
      timeSlotsByDate[dateKey] = timeSlotsByDate[dateKey]!;
    }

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

      Get.to(() => CustomNavigationBar());

      // Delay the snackbar to ensure it doesn't get triggered twice
      Future.delayed(Duration(milliseconds: 200), () {
        Get.snackbar(
          isRemoval ? "Slot Removed" : "Success",
          isRemoval
              ? "The selected time slot was removed successfully."
              : "Availability saved successfully.",
          backgroundColor: isRemoval ? Colors.orange : Colors.green,
          colorText: Colors.white,
        );
      });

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
