import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
class RequestUserCallController extends GetxController {

  var selectedDate = ''.obs;
  var selectedTimeZone = ''.obs;
  var selectedTimeSlot = ''.obs;



  Future<void> pickDateOfBirth(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(), // Set a reasonable first date
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      selectedDate.value = DateFormat('yyyy-MM-dd').format(pickedDate);
      print("Selected Date: $selectedDate");
    }
  }

}


class TimezoneController extends GetxController {
  var availableTimezones = <String>[].obs; // List of available time zones
  var selectedTimezone = ''.obs; // Selected time zone

  @override
  void onInit() {
    super.onInit();
    _initializeTimezones(); // Load timezones on controller init
  }

  Future<void> _initializeTimezones() async {
    try {
      // Initialize timezone data
      tz.initializeTimeZones();

      // Fetch available timezones using flutter_native_timezone
      // final List<String> timeZones = await FlutterNativeTimezone.getAvailableTimezones();

      // availableTimezones.value = timeZones; // Update the observable list
    } catch (e) {
      print('Error initializing timezones: $e');
    }
  }

  // Function to get GMT offset and abbreviation for the selected timezone
  String getTimezoneDisplay(String timezone) {
    final location = tz.getLocation(timezone);
    final now = tz.TZDateTime.now(location);

    // Get GMT offset and abbreviation
    final offset = now.timeZoneOffset;
    final hours = offset.inHours;
    final minutes = offset.inMinutes.remainder(60);
    final sign = hours >= 0 ? '+' : '-';
    final gmtOffset = 'GMT$sign${hours.abs().toString().padLeft(2, '0')}:${minutes.abs().toString().padLeft(2, '0')}';
    final abbreviation = now.timeZoneName;

    return '$timezone ($gmtOffset, $abbreviation)';
  }
}
