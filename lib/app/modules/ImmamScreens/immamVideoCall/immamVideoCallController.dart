import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../MyScheduled/myScheduleCallScreen.dart';
import '../../notificationservice/notificationService.dart';
import '../../session_Management/sessionManagement.dart';

class ImmamvideocallController extends GetxController {
  var familyMembers = <Map<String, dynamic>>[].obs; // Family members list
  var showAddFamilyForm = false.obs; // Moved to controller
  var emails = <String>[].obs;
  var loggedInUserName = ''.obs; // Store logged-in user gender
  var loggedInUserid = ''.obs; // Store logged-in user gender
  final sessionManager = SessionManager();
  var isLoading = true.obs; // Add loading indicator
  var imamSchedule = <String, dynamic>{}.obs;

  var addImam = false.obs;
  var imamList = <Map<String, dynamic>>[].obs; // List of available Imams
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var imamsList = <Map<String, dynamic>>[].obs; // Observable list to store imam data
  var selectedImam = Rx<Map<String, dynamic>?>(null); // Store selected Imam
  // New reactive variable to manage scheduled call state
  var isCallScheduled = false.obs;

  void selectImam(Map<String, dynamic> imam) {
    selectedImam.value = imam;
  }
  // New variables for selected Imam details
  var isImamSelected = false.obs;
  var selectedImamDetails = <String, dynamic>{}.obs;

  void deselectImam() {
    isImamSelected.value = false;
    selectedImamDetails.clear();
  }

  // Toggle email selection for invitees
  void toggleInviteeSelection(String email) {
    if (emails.contains(email)) {
      emails.remove(email);
    } else {
      emails.add(email);
    }
  }
  void onInit() {
    fetchUserData();
    super.onInit();
  }
  String generateCallID() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random rnd = Random();
    return String.fromCharCodes(Iterable.generate(
        8, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))));
  }
  Future<void> fetchUserData() async {
    try {
      // Fetch session data
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      String? userType = session['userType']; // Initial userType from session

      if (userId == null || userId.isEmpty) {
        print("User ID is missing or invalid.");
        return;
      }

      print("Fetching data for userId: $userId");

      // If userType is null, determine dynamically from collections
      if (userType == null || userType.isEmpty) {
        // Check the `users` collection
        final userDoc = await _firestore.collection('users').doc(userId).get();
        if (userDoc.exists) {
          userType = 'User';
        } else {
          // Check the `imams` collection
          final imamDoc = await _firestore.collection('imams').doc(userId).get();
          if (imamDoc.exists) {
            userType = 'Imam';
          }
        }
      }

      if (userType == null) {
        print("Unable to determine userType for userId: $userId");
        return;
      }

      print("User type determined as: $userType");

      // Fetch user data from the appropriate collection
      final collection = userType == "Imam" ? 'imams' : 'users';
      final userDoc = await _firestore.collection(collection).doc(userId).get();

      if (userDoc.exists) {
        final userData = userDoc.data()!;
        print("Fetched data from $collection collection:");
        print(userData);

        loggedInUserid.value = userId;
        loggedInUserName.value = userData['name'] ?? 'Unknown';

        // Example: Print specific fields
        print("Name: ${userData['name']}");
        print("Gender: ${userData['gender']}");
        print("Location: ${userData['location']}");
        print("Email: ${userData['email']}");
      } else {
        print("No document found in $collection for userId: $userId");
      }
    } catch (e) {
      print("Error fetching user data: $e");
    } finally {
      isLoading.value = false;
    }
  }
  // Function to fetch Imam list (you can customize this to fetch from Firebase or any source)


  // Method to save scheduled call to Firebase with the generated call ID
  // Future<void> saveScheduledCallToFirebase({
  //   required String requestedById,
  //   required String requestedByname,
  //   required String date,
  //   required String time,
  //   required String callRequestId,
  //   String? ImamID,  // Optional if Imam is not selected
  //   String? ImamName,
  // }) async {
  //   final String callerId = generateCallID();
  //
  //   // Include Imam details only if an Imam is selected
  //   final newCallData = {
  //     "scheduledById": loggedInUserid.value,
  //     "scheduledByName":loggedInUserName.value,
  //     "requestedById": requestedById,
  //     "requestedByName": requestedByname,
  //     "callerId": callerId,
  //     "date": date,
  //     "time": time,
  //     "timestamp": FieldValue.serverTimestamp(),
  //
  //   };
  //
  //   try {
  //     await FirebaseFirestore.instance.collection('ImamCalls').add(newCallData);
  //
  //     await FirebaseFirestore.instance
  //         .collection('ImmamCallRequests')
  //         .doc(callRequestId)
  //         .delete();
  //     // Update the state to indicate the call is scheduled
  //     isCallScheduled.value = true;
  //
  //     Get.snackbar("Success", "Call scheduled successfully!",
  //         backgroundColor: Colors.green, colorText: Colors.white);
  //     Get.off(() => MyScheduleCallScreen());
  //   } catch (e) {
  //     Get.snackbar("Error", "Failed to schedule call.",
  //         backgroundColor: Colors.red, colorText: Colors.white);
  //   }
  // }
  Future<void> saveScheduledCallToFirebase({
    required String requestedById,
    required String requestedByname,
    required String date,
    required String time,
    required String callRequestId,
    required String duration,

  }) async {
    final String callerId = generateCallID();

    final newCallData = {
      "scheduledById": loggedInUserid.value,  // Imam ID
      "scheduledByName": loggedInUserName.value,  // Imam Name
      "requestedById": requestedById,
      "requestedByName": requestedByname,
      "callerId": callerId,
      "date": date,
      "time": time,
      "ImamID":loggedInUserid.value,
      'duration':duration,
      "timestamp": FieldValue.serverTimestamp(),
    };

    try {
      // ✅ Save scheduled call to Firestore
      final scheduledCallDoc = await FirebaseFirestore.instance.collection('ImamCalls').add(newCallData);
      print("Scheduled call saved successfully: ${scheduledCallDoc.id}");

      // ✅ Delete the original call request
      await FirebaseFirestore.instance.collection('ImmamCallRequests').doc(callRequestId).delete();

      // ✅ Retrieve the requested user's OneSignal token
      DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(requestedById).get();
      String? userDeviceToken = userDoc.data() != null ? userDoc.get('onesignal_player_id') as String? : null;

      // ✅ Create a notification for the requested user
      final userNotificationData = {
        'toUserId': requestedById,
        'message': "Your call has been scheduled for $date at $time.",
        'timestamp': FieldValue.serverTimestamp(),
        'status': 'callScheduled',
        'relatedCallId': scheduledCallDoc.id,
      };
      await FirebaseFirestore.instance.collection('Notifications').add(userNotificationData);
      print("User notification created successfully.");

      // ✅ Send push notification to the requested user if they have a device token
      if (userDeviceToken != null && userDeviceToken.isNotEmpty) {
        await NotificationService().sendOneSignalNotification(
          userDeviceToken,
          "Call Scheduled ✅",
          "Your call has been scheduled for $date at $time.",
          "callSchedule",
        );
        print("Push notification sent to user.");
      } else {
        print("No device token found for user: $requestedById. Push notification skipped.");
      }

      // ✅ Show success message
      Get.snackbar("Success", "Call scheduled successfully!", backgroundColor: Colors.green, colorText: Colors.white);
      Get.off(() => MyScheduleCallScreen());
    } catch (e) {
      print("Error scheduling call: $e");
      Get.snackbar("Error", "Failed to schedule call.", backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

}
