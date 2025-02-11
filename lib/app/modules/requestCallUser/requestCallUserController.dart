import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../../navbar.dart';
import '../notificationservice/notificationService.dart';
import '../session_Management/sessionManagement.dart';

class RequestUserCallController extends GetxController {
  final String userId;

  var userName = ''.obs; // Observable variable for user name
  var selectedDate = ''.obs;
  var selectedTimeZone = ''.obs;
  var selectedTimeSlot = ''.obs;
  var showCalendar = false.obs;
  var isTimePickerVisible = false.obs;
  var isSlotFormVisible = true.obs;
  var timeError = false.obs;
  var emails = <String>[].obs;

  var availableDates = <DateTime>[].obs;
  var availableTimeSlots = <String>[].obs;
  var availableTimeZone = ''.obs;
  var isLoading = true.obs;
  var availabilityErrorMessage = ''.obs; // New variable for error message


  RequestUserCallController(this.userId) {
    print("User ID in constructor: $userId");
  }

  @override
  void onInit() {
    super.onInit();
    fetchUserAvailability();
  }

  @override
  void onClose() {
    super.onClose();
    print("RequestUserCallController instance deleted for user ID: $userId");
    print("RequestUserCallController instance deleted for user ID: $userId");
    Get.delete<RequestUserCallController>(tag: userId, force: true);
    // Get.delete<RequestUserCallController>(tag: userId);

  }

  Future<void> fetchUserAvailability() async {
    try {
      isLoading.value = true;
      availabilityErrorMessage.value = ''; // Clear previous error messages

      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      if (userDoc.exists) {
        Map<String, dynamic> data = userDoc.data() as Map<String, dynamic>;
        userName.value = data['name'] ?? 'User';
        availableTimeZone.value =  data['femaleTimeZone'] ?? '';

        if (data['availability'] == null || data['availability'].isEmpty) {
          availabilityErrorMessage.value = "${userName.value} has not added any availability for meetings.";
          availableDates.clear();
          availableTimeSlots.clear();
          return;
        }

        Map<String, dynamic> availability = data['availability'];
        availableDates.value = availability.keys.map((date) {
          return DateFormat('yyyy-MM-dd').parse(date);
        }).toList();


        if (availableDates.isNotEmpty) {
          loadAvailableSlotsForDay(availableDates.first);
        }
      } else {
        availabilityErrorMessage.value = "User data not found for ID: $userId.";
      }
    } catch (e) {
      availabilityErrorMessage.value = "Error fetching availability: $e";
    } finally {
      isLoading.value = false;
    }
  }

  void loadAvailableSlotsForDay(DateTime selectedDay) {
    selectedDate.value = DateFormat('yyyy-MM-dd').format(selectedDay);
    FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .get()
        .then((snapshot) {
      final availability = snapshot['availability'][selectedDate.value];
      if (availability == null || availability['timeSlots'] == null) {
        availabilityErrorMessage.value = "${userName.value} has no available time slots for the selected date.";
        availableTimeSlots.clear();
      } else {
        availableTimeSlots.value = List<String>.from(availability['timeSlots']);
      }
    }).catchError((e) {
      availabilityErrorMessage.value = "Error loading time slots: $e";
    });
  }
  Future<void> requestCall() async {
    try {
      isLoading.value = true; // Start loader
      final sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final loggedInUserId = session['userId'];

      if (loggedInUserId == null) {
        print("Error: No logged-in user ID found in session.");
        return;
      }

      if (selectedTimeSlot.isEmpty || selectedDate.isEmpty) {
        print("Error: Date or time slot is not selected.");
        Get.snackbar(
          "Error",
          "Please select a date and time slot.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      // Check if the same user has already made a request
      final callRequestsSnapshot = await FirebaseFirestore.instance
          .collection('callRequests')
          .where('requestedBy', isEqualTo: loggedInUserId)
          .where('requestedTo', isEqualTo: userId)
          .where('date', isEqualTo: selectedDate.value)
          .where('timeSlot', isEqualTo: selectedTimeSlot.value)
          .get();

      if (callRequestsSnapshot.docs.isNotEmpty) {
        print("Error: A call request for the selected date and time already exists for this user.");
        Get.snackbar(
          "Error",
          "You have already made a call request to this user for the selected date and time.",
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
        return;
      }

      // Retrieve recipient's document from Firestore
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      // ✅ Check if "deviceToken" exists in Firestore
      String? deviceToken;
      String? playerid;
      if (userDoc.exists && userDoc.data() != null) {
        Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
        deviceToken = userData.containsKey('deviceToken') ? userData['deviceToken'] : null;
        playerid = userData.containsKey('onesignal_player_id') ? userData['onesignal_player_id'] : null;
      }

      // Create new request data
      final requestData = {
        'requestedBy': loggedInUserId,
        'requestedTo': userId,
        'requestedToName': userName.value,
        'date': selectedDate.value,
        'timeSlot': selectedTimeSlot.value,
        'status': 'pending',
        'timestamp': FieldValue.serverTimestamp(),
      };

      // Save call request to Firestore
      final callRequestDoc = await FirebaseFirestore.instance
          .collection('callRequests')
          .add(requestData);

      print("✅ Call request sent successfully: ${callRequestDoc.id}");

      // Create a notification for the recipient user
      final notificationData = {
        'toUserId': userId,
        'message': "You have a new call request for ${selectedDate.value} at ${selectedTimeSlot.value}.",
        'timestamp': FieldValue.serverTimestamp(),
        'status': 'callreqwaiting',
        'relatedCallRequestId': callRequestDoc.id, // Reference to the call request
      };

      await FirebaseFirestore.instance.collection('Notifications').add(notificationData);
      print("✅ Notification created successfully.");

      // ✅ Show Success Snackbar (Always)
      Get.snackbar(
        "Success",
        "Call request sent successfully.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // ✅ Send push notification only if "deviceToken" exists
      if (deviceToken != null && deviceToken.isNotEmpty) {
        try {
          // await NotificationService().sendPushNotification(
          //   deviceToken,
          //   "New Call Request 📞",
          //   "You have a new call request on ${selectedDate.value} at ${selectedTimeSlot.value}.",
          // );
          print("player id = $playerid");
          await NotificationService().sendOneSignalNotification(
              playerid.toString(),
              "You have a new call request on ${selectedDate.value} at ${selectedTimeSlot.value}.",
              "New Call Request 📞",
            "home"
            // "A call request to you has been canceled.",
          );
          print("✅ Push notification sent successfully.");
        } catch (e) {
          print("❌ Failed to send push notification: $e");
        }
      } else {
        print("⚠️ No device token found for user: $userId. Push notification skipped.");
      }

      // Navigate to the main screen after sending the request
      Get.offAll(CustomNavigationBar());

    } catch (e) {
      print("❌ Error sending call request: $e");
      Get.snackbar(
        "Error",
        "Failed to send call request.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false; // Stop loader
    }
  }


  void selectDate(DateTime date) {
    print("Date selected: $date");
    loadAvailableSlotsForDay(date);
  }

  void selectTimeSlot(String timeSlot) {
    selectedTimeSlot.value = timeSlot;
    print("Time Slot selected: $timeSlot");
  }

  void updateSelectedTime(DateTime time) {
    String formattedTime = DateFormat.jm().format(time);
    selectedTimeSlot.value = formattedTime;
    print("Selected time updated to: $formattedTime");
  }

  void addEmail(String email) {
    if (email.isNotEmpty && !emails.contains(email)) {
      emails.add(email);
      print("Email added: $email");
    } else {
      print("Invalid or duplicate email, not added: $email");
    }
  }

  void removeEmail(String email) {
    emails.remove(email);
    print("Email removed: $email");
  }

  void toggleTimePickerVisibility() {
    isTimePickerVisible.value = !isTimePickerVisible.value;
    print("Time picker visibility toggled: ${isTimePickerVisible.value}");
  }
}

class TimezoneController extends GetxController {
  var availableTimezones = <String>[].obs;
  var selectedTimezone = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeTimezones();
  }

  Future<void> _initializeTimezones() async {
    try {
      tz.initializeTimeZones();
      print("Timezone data initialized.");
    } catch (e) {
      print("Error initializing timezones: $e");
    }
  }

  String getTimezoneDisplay(String timezone) {
    final location = tz.getLocation(timezone);
    final now = tz.TZDateTime.now(location);

    final offset = now.timeZoneOffset;
    final hours = offset.inHours;
    final minutes = offset.inMinutes.remainder(60);
    final sign = hours >= 0 ? '+' : '-';
    final gmtOffset =
        'GMT$sign${hours.abs().toString().padLeft(2, '0')}:${minutes.abs().toString().padLeft(2, '0')}';
    final abbreviation = now.timeZoneName;

    return '$timezone ($gmtOffset, $abbreviation)';
  }
}
