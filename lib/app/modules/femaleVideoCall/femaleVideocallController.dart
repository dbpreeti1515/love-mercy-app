
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../MyScheduled/myScheduleCallScreen.dart';
import '../session_Management/sessionManagement.dart';

class FemalevideocallController extends GetxController {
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

  void selectImam(Map<String, dynamic> imam) {
    selectedImam.value = imam;
  }
  // New variables for selected Imam details
  var isImamSelected = false.obs;
  var selectedImamDetails = <String, dynamic>{}.obs;

  // void selectImam(Map<String, dynamic> imam) {
  //   isImamSelected.value = true;
  //   selectedImamDetails.value = imam;
  // }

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
    // fetchFamilyMembers();
    fetchUserData();
    // fetchUserSubscriptionSchedule();
    subscribeToUserSubscriptionSchedule();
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
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      final userType = session['userType'];
      loggedInUserid.value = session['userId']!;

      if (userId != null && userType != null) {
        final collection = userType == "imam" ? 'imams' : 'users';
        final userDoc = await _firestore.collection(collection).doc(userId).get();

        if (userDoc.exists) {
          final userData = userDoc.data()!;
          loggedInUserName.value = userData['name'] ?? 'Unknown'; // Store logged-in user’s gender
        } else {
          print("User document not found.");
        }
      } else {
        print("User ID or User Type is null.");
      }
    } catch (e) {
      print("Error fetching user data: $e");
    } finally {
      isLoading.value = false;
    }
  }
   // Function to fetch Imam list (you can customize this to fetch from Firebase or any source)

  /// Subscribe to user subscription schedule in real-time
  void subscribeToUserSubscriptionSchedule() {
    try {
      final session = sessionManager.getUserSession();
      session.then((sessionData) {
        final userId = sessionData['userId'];
        if (userId != null && userId.isNotEmpty) {
          _firestore
              .collection('users')
              .doc(userId)
              .snapshots()
              .listen((DocumentSnapshot snapshot) {
            if (snapshot.exists) {
              final data = snapshot.data() as Map<String, dynamic>;
              if (data.containsKey('WaliRequest')) {
                final WaliRequest= data['WaliRequest'];
                imamSchedule.value = {
                  'imamID': WaliRequest['imamId'] ?? 'Unknown Id',
                  'imamName': WaliRequest['imamName'] ?? 'Unknown Imam',
                  'date': WaliRequest['date'] ?? 'No date available',
                  'timeSlot': WaliRequest['timeSlot'] ?? 'No time slot available',
                  'duration':WaliRequest['duration'] ?? 0,
                  // 'amount': subscription['amount'] ?? 0,
                  'timeZone': WaliRequest['timeZone'] ?? 'Unknown time zone',
                };
              } else {
                imamSchedule.clear(); // Clear if no subscription exists
              }
            }
          });
        } else {
          print("Error: No user ID found in session.");
        }
      });
    } catch (e) {
      print("Error subscribing to user subscription schedule: $e");
    }
  }
  // Method to save scheduled call to Firebase with the generated call ID
  Future<void> saveScheduledCallToFirebase({
    required String requestedById,
    required String requestedByname,
    required String date,
    required String time,
    required String callRequestId,
    String? ImamID,  // Optional if Imam is not selected
    String? ImamName,
  }) async {
    final String callerId = generateCallID();

    // Include Imam details only if an Imam is selected
    final newCallData = {
      "scheduledById": loggedInUserid.value,
      "scheduledByName":loggedInUserName.value,
      "requestedById": requestedById,
      "requestedByName": requestedByname,
      "callerId": callerId,
      "date": date,
      "time": time,
      "timestamp": FieldValue.serverTimestamp(),
      if (ImamID != null) "ImamID": ImamID,
      if (ImamName != null) "ImamName": ImamName,
    };

    try {
      await FirebaseFirestore.instance.collection('ScheduledCalls').add(newCallData);

      await FirebaseFirestore.instance
          .collection('callRequests')
          .doc(callRequestId)
          .delete();

      Get.snackbar("Success", "Call scheduled successfully!",
          backgroundColor: Colors.green, colorText: Colors.white);
      Get.off(() => MyScheduleCallScreen());
    } catch (e) {
      Get.snackbar("Error", "Failed to schedule call.",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
}
