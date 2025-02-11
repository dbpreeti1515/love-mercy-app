import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../navbar.dart';
import '../StripeService/stripeService.dart';
import '../notificationservice/notificationService.dart';
import '../session_Management/sessionManagement.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class waliRequestController extends GetxController {
  final String? requestType;

  waliRequestController({this.requestType}); // Made optional using nullable type

  // var requestType = ''.obs; // Observable for request type

  var emails = <String>[].obs; // Observable list of emails
  var selectedDate = ''.obs;
  var selectedimmamDate = ''.obs;
  var selectedTimeSlot = ''.obs;
  var availableDates = <String>{}.obs;
  var timeSlots30Mins = <String>[].obs; // Update to RxList<String>
  var timeSlots50Mins = <String>[].obs; // Update to RxList<String>
  var loggedInUserId = ''.obs; // Track the logged-in user ID
  final sessionManager = SessionManager(); // Session manager instance
  var isLoading = true.obs;
  var userName = ''.obs;
  String currentUserGender = '';
  RxList<bool> isSelected = [true, false].obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<Map<String, dynamic>> availabilitySlots = [];

  void processAvailabilityData(Map<String, dynamic> imamData) {
    availabilitySlots = List<Map<String, dynamic>>.from(
        imamData['availability_slots'] ?? []
    );

    var dateSet = <String>{};

    for (var slot in availabilitySlots) {
      var date = DateFormat('yyyy-MM-dd').format(slot['dateTime'].toDate());
      var slotType = slot['serviceType'] ?? '';

      if (requestType == slotType) {
        dateSet.add(date);
      }
    }

    availableDates.value = dateSet;
  }


  void updateTimeSlotsForSelectedDate() {
    if (selectedDate.value.isEmpty) return;

    // Clear the selected time slot when the date changes
    selectedTimeSlot.value = '';

    var selectedSlots = availabilitySlots.where((slot) {
      var slotDate = DateFormat('yyyy-MM-dd').format(slot['dateTime'].toDate());
      return slotDate == selectedDate.value && slot['serviceType'] == requestType;
    });
    // For 30-minute slots
    timeSlots30Mins.value = selectedSlots
        .where((slot) => slot['duration'] == 30)
        .map((slot) {
      var dateTime = slot['dateTime'].toDate();
      var timeZone = slot['timeZone'] ?? 'UTC';
      var tzDateTime = convertToTimezone(dateTime, timeZone);
      return '${DateFormat('hh:mm a').format(tzDateTime)} ($timeZone)';
    }).toList();

    timeSlots50Mins.value = selectedSlots
        .where((slot) => slot['duration'] == 50)
        .map((slot) {
      var dateTime = slot['dateTime'].toDate();
      var timeZone = slot['timeZone'] ?? 'UTC';
      var tzDateTime = convertToTimezone(dateTime, timeZone);
      return '${DateFormat('hh:mm a').format(tzDateTime)} ($timeZone)';
    }).toList();
  }

// Update session selection (30 mins / 50 mins)
  void updateSessionSelection(int index) {
    for (int i = 0; i < isSelected.length; i++) {
      isSelected[i] = i == index;
    }
    isSelected.refresh(); // Explicitly trigger reactivity
    print("Updated isSelected: $isSelected");
    update();

    // Clear the selected time slot when switching session duration
    selectedTimeSlot.value = '';
  }

  var isCalendarVisible = false.obs;

  // var isSelected = [true, false].obs;
  // Get logged-in user ID from session
  @override
  void onInit() {
    super.onInit();
    fetchUserData();
    print(requestType);
    print("kkkkkkkkkk");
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

  // TimeZone Converter
  tz.TZDateTime convertToTimezone(DateTime dateTime, String timezone) {
    tz.initializeTimeZones();
    final location = tz.getLocation(timezone);
    return tz.TZDateTime.from(dateTime, location); // Return the converted time
  }

  Future<void> fetchUserData() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      final userType = session['userType'];

      if (userId != null && userType != null) {
        final userDoc = await _firestore
            .collection(userType == "imam" ? 'imams' : 'users')
            .doc(userId)
            .get();

        if (userDoc.exists) {
          final userData = userDoc.data()!;
          userName.value = userData['name'] ?? 'Guest';
          currentUserGender = userData['gender'] ?? '';

          // Check subscription details
        }
      }
    } catch (e) {
      print("Error fetching user data: $e");
    } finally {
      isLoading.value = false;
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

  // Save subscription details to Firebase immam An User
  Future<void> saveSubscriptionDetails(
      int amount, Map<String, dynamic> imamData) async {
    final userId = loggedInUserId.value;
    final selectedDate = this.selectedDate.value;
    final selectedTimeSlot = this.selectedTimeSlot.value;
    final duration = isSelected[0] ? 30 : 50;

    // Imam details
    final imamId = imamData['uid'] ?? 'unknown';
    final imamName = imamData['name'] ?? 'Unknown Imam';
    final imamTimezone = imamData['timeZone'] ?? "Unknown";

    final subscriptionDetails = {
      'date': selectedDate,
      'timeSlot': selectedTimeSlot,
      'timeZone': imamTimezone,
      'duration': duration,
      'amount': amount,
      'imamId': imamId,
      'imamName': imamName,
    };

    final paymentDetails = {
      'date': selectedDate,
      'timeSlot': selectedTimeSlot,
      'timeZone': imamTimezone,
      'duration': duration,
      'amount': amount,
      'userId': userId,
      'userName': userName.value,
    };

    try {
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'subscription': subscriptionDetails,
        'subscriptionTimestamp': DateTime.now(), // Add timestamp separately
      });

      await FirebaseFirestore.instance.collection('imams').doc(imamId).update({
        'Payment': FieldValue.arrayUnion([
          {
            ...paymentDetails,
            'timestamp': DateTime.now(), // Add timestamp separately
          }
        ]),
      });

      // Get.snackbar(
      //   "Success",
      //   "Subscription details saved successfully.",
      //   backgroundColor: Colors.green,
      //   colorText: Colors.white,
      // );
    } catch (e) {
      print("Error saving subscription details: $e");
      Get.snackbar(
        "Error",
        "Failed to save subscription details. Please try again.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Save subscription details to Firebase immam An User
  Future<void> saveWaliRequest(Map<String, dynamic> imamData) async {
    final userId = loggedInUserId.value;
    final selectedDate = this.selectedDate.value;
    final selectedTimeSlot = this.selectedTimeSlot.value;
    // final timeZone = DateTime.now().timeZoneName;
    final duration = isSelected[0] ? 30 : 50;

    // Imam details
    final imamId = imamData['uid'] ?? 'unknown';
    final imamName = imamData['name'] ?? 'Unknown Imam';
    // final imamTimezone = imamData['timeZone'] ?? 'UTC';

    print(imamData);
    print([imamId, imamName]);

    final WaliRequestDetails = {
      'date': selectedDate,
      'timeSlot': selectedTimeSlot,
      // 'timeZone': imamTimezone,
      'duration': duration,
      'imamId': imamId,
      'imamName': imamName,
      'timestamp': FieldValue.serverTimestamp(),
    };

    // Update the user's document with the subscription details
    try {
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'WaliRequest': WaliRequestDetails,
      });
      // await requestCall(imamData);

      Get.snackbar("Success", "Wali Call Request Sent Successfully.",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      print("Error saving subscription details: $e");
      Get.snackbar(
          "Error", "Failed to save subscription details. Please try again.",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  // Function to add email to the list
  void addEmail(String email) {
    if (email.isNotEmpty && !emails.contains(email)) {
      emails.add(email);
    }
  }

  // Handle the payment and save subscription if successful
  Future<void> handlePayment(
      imamData,
      String amount,
      ) async {
    try {
      isLoading.value = true; // Start loading

      // Step 1: Create Payment Intent
      var paymentIntentData = await StripePaymentService.createPaymentIntent(amount, 'usd');

      if (paymentIntentData == null || paymentIntentData['client_secret'] == null) {
        throw Exception('Failed to create payment intent.');
      }

      // Step 2: Initialize Payment Sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntentData['client_secret'],
          merchantDisplayName: 'inloveandmercy',
          style: ThemeMode.system,
        ),
      );

      // Step 3: Display the Payment Sheet
      await Stripe.instance.presentPaymentSheet();

      // Step 4: Handle Payment Success
      int amountInt = int.tryParse(amount) ?? 0; // Default to 0 if conversion fails
      await requestCall(imamData);
      await saveSubscriptionDetails(amountInt, imamData);

      // Navigate to the desired screen
      Get.to(() => CustomNavigationBar(initialIndex: 2));

      // Show Success Notification (Replace with your custom UI if preferred)
      showCustomNotification('Payment Successful', 'You have successfully requested a call!');
    } catch (e) {
      // Log the error for debugging purposes
      print("Payment error: $e");

      // Show Error Notification (Replace with your custom UI if preferred)
      showCustomNotification('Payment Failed', 'Payment failed. Please try again.', isError: true);
    } finally {
      isLoading.value = false; // Stop loading
    }
  }

  void showCustomNotification(String title, String message, {bool isError = false}) {
    // Replace this with your custom UI for notifications
    print('${isError ? 'Error' : 'Success'}: $title - $message');
  }

  Future<void> requestCall(imamData) async {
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

      // Fetch the Imam ID from the imamData (passed to the function or from another source)
      final imamId = imamData['uid'] ??
          ''; // Make sure imamData is available in this scope

      if (imamId.isEmpty) {
        print("Error: Imam ID is missing.");
        return;
      }

      // Check if the same user (loggedInUserId) has already made a request
      final callRequestsSnapshot = await FirebaseFirestore.instance
          .collection('ImmamCallRequests')
          .where('requestedBy', isEqualTo: loggedInUserId)
          .where('requestedTo',
              isEqualTo: imamId) // Use Imam ID instead of userId
          .where('date', isEqualTo: selectedDate.value)
          .where('timeSlot', isEqualTo: selectedTimeSlot.value)
          .get();

      if (callRequestsSnapshot.docs.isNotEmpty) {
        print(
            "Error: A call request for the selected date and time already exists for this Imam.");
        Get.snackbar(
          "Error",
          "You have already made a call request to this Imam for the selected date and time.",
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
        return;
      }

      // Create new request data
      final requestData = {
        'requestedBy': loggedInUserId,
        'requestedTo': imamId, // Assign Imam ID as the user ID
        'date': selectedDate.value,
        'timeSlot': selectedTimeSlot.value,
        'status': 'pending',
        'timestamp': FieldValue.serverTimestamp(),
      };

      // Save call request to Firestore
      final callRequestDoc = await FirebaseFirestore.instance
          .collection('ImmamCallRequests')
          .add(requestData);

      print("Call request sent successfully: ${callRequestDoc.id}");

      // Create a notification for the recipient Imam (using Imam ID)
      final notificationData = {
        'toUserId': imamId, // Send notification to Imam using Imam ID
        'message':
            "You have a new call request for ${selectedDate.value} at ${selectedTimeSlot.value}.",
        'timestamp': FieldValue.serverTimestamp(),
        'status': 'callreqwaiting',
        'relatedCallRequestId':
            callRequestDoc.id, // Reference to the call request
      };

      await FirebaseFirestore.instance
          .collection('Notifications')
          .add(notificationData);

      print("Notification created successfully.");
      String? imamDeviceToken;
      if (imamId != null) {
        DocumentSnapshot imamDoc = await FirebaseFirestore.instance
            .collection('imams')
            .doc(imamId)
            .get();

        imamDeviceToken = imamDoc.data() != null ? imamDoc.get('onesignal_player_id') as String? : null;
      }
      if (imamId != null && imamDeviceToken != null && imamDeviceToken.isNotEmpty) {
        await NotificationService().sendOneSignalNotification(
            imamDeviceToken,
            "You have a new call request for ${selectedDate.value} at ${selectedTimeSlot.value}.",
            "New Call Request 📞",
            "home"
          // "A call request to you has been canceled.",
        );
        print("Push notification sent to Imam.");
      } else if (imamId != null) {
        print("No device token found for Imam: $imamId. Push notification skipped.");
      }
      // Get.snackbar(
      //   "Success",
      //   "Call request and notification sent successfully.",
      //   backgroundColor: Colors.green,
      //   colorText: Colors.white,
      // );
    } catch (e) {
      print("Error sending call request: $e");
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

  // Function to remove email from the list
  void removeEmail(String email) {
    emails.remove(email);
  }

  // Toggle calendar visibility
  void toggleCalendarVisibility() {
    isCalendarVisible.value = !isCalendarVisible.value;
  }
}
