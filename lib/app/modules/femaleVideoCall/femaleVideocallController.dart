
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../MyScheduled/myScheduleCallScreen.dart';
import '../notificationservice/notificationService.dart';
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
  var isScheduling = false.obs; // Observable boolean for loading state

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
      String? ImamID, // Optional if Imam is not selected
      String? ImamName}) async {
    try {
      isScheduling.value = true; // Start loading

      final sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final loggedInUserId = session['userId'];

      if (loggedInUserId == null) {
        print("Error: No logged-in user ID found in session.");
        return;
      }

      final String callerId = generateCallID();

      // Create new scheduled call data
      final scheduledCallData = {
        "scheduledById": loggedInUserId,
        "scheduledByName": loggedInUserName.value,
        "requestedById": requestedById,
        "requestedByName": requestedByname,
        "callerId": callerId,
        "date": date,
        "time": time,
        "timestamp": FieldValue.serverTimestamp(),
        if (ImamID != null) "ImamID": ImamID,
        if (ImamName != null) "ImamName": ImamName,
      };

      // Save scheduled call to Firestore
      final scheduledCallDoc = await FirebaseFirestore.instance
          .collection('ScheduledCalls')
          .add(scheduledCallData);

      print("Scheduled call saved successfully: ${scheduledCallDoc.id}");



      // Delete the original call request
      await FirebaseFirestore.instance.collection('callRequests').doc(callRequestId).delete();
      print("Call request deleted successfully.");

      // Retrieve recipient's (requestedBy) document
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(requestedById)
          .get();

      // Check if "deviceToken" exists before accessing it
      String? userDeviceToken = userDoc.data() != null && (userDoc.data() as Map<String, dynamic>).containsKey('onesignal_player_id')
          ? userDoc.get('onesignal_player_id') as String?
          : null;

      // Retrieve Imam's document if assigned
      String? imamDeviceToken;
      if (ImamID != null) {
        DocumentSnapshot imamDoc = await FirebaseFirestore.instance
            .collection('imams')
            .doc(ImamID)
            .get();

        // Check if "deviceToken" exists before accessing it
        imamDeviceToken = imamDoc.data() != null && (imamDoc.data() as Map<String, dynamic>).containsKey('onesignal_player_id')
            ? imamDoc.get('onesignal_player_id') as String?
            : null;
      }

      // Create notification for user
      final userNotificationData = {
        'toUserId': requestedById,
        'message': "Your call has been scheduled for $date at $time.",
        'timestamp': FieldValue.serverTimestamp(),
        'status': 'callScheduled',
        'relatedCallId': scheduledCallDoc.id,
      };
      await FirebaseFirestore.instance.collection('Notifications').add(userNotificationData);
      print("User notification created successfully.");

      // Create notification for Imam if assigned
      if (ImamID != null) {
        final imamNotificationData = {
          'toUserId': ImamID,
          'message': "You have been assigned a call on $date at $time.",
          'timestamp': FieldValue.serverTimestamp(),
          'status': 'callScheduled',
          'relatedCallId': scheduledCallDoc.id,
        };
        await FirebaseFirestore.instance.collection('Notifications').add(imamNotificationData);
        print("Imam notification created successfully.");
      }

      // ✅ Send push notifications only if the device token exists
      if (userDeviceToken != null && userDeviceToken.isNotEmpty) {
        await NotificationService().sendOneSignalNotification(
          userDeviceToken,
          "Call Scheduled ✅",
          "Your call has been scheduled for $date at $time.",
          "callSchedule"
        );
        print("Push notification sent to user.");
      } else {
        print("No device token found for user: $requestedById. Push notification skipped.");
      }

      if (ImamID != null && imamDeviceToken != null && imamDeviceToken.isNotEmpty) {
        await NotificationService().sendOneSignalNotification(
          imamDeviceToken,
          "New Scheduled Call 📞",
          "You have a scheduled call on $date at $time.",
          "callSchedule"
        );
        print("Push notification sent to Imam.");
      } else if (ImamID != null) {
        print("No device token found for Imam: $ImamID. Push notification skipped.");
      }

      Get.snackbar(
        "Success",
        "Call scheduled successfully.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      if (ImamID != null) {
        print(ImamID);
        print("ppppppp");
        await removeSpecificWali(loggedInUserId, ImamID);
      }
      Get.off(MyScheduleCallScreen());
    } catch (e) {
      print("Error scheduling call: $e");
      Get.snackbar(
        "Error",
        "Failed to schedule call.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isScheduling.value = false; // Stop loading
    }
  }
  Future<void> removeSpecificWali(String userID, String waliID) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      DocumentReference userDocRef = firestore.collection("users").doc(userID);

      // Fetch current waliRequest field
      DocumentSnapshot userSnapshot = await userDocRef.get();

      if (userSnapshot.exists) {
        Map<String, dynamic>? userData = userSnapshot.data() as Map<String, dynamic>?;
        print("🔥 Current User Data: $userData"); // Debugging

        if (userData != null && userData.containsKey("WaliRequest")) {
          var waliData = userData["WaliRequest"];
          print("🔥 Current WaliRequest: $waliData"); // Debugging

          if (waliData is List) {
            // ✅ It's a list, process normally
            List<dynamic> waliList = List.from(waliData);
            List<dynamic> updatedWaliList = waliList.where((wali) {
              return wali is Map<String, dynamic> && wali["imamId"] != waliID;
            }).toList();

            await userDocRef.update({"WaliRequest": updatedWaliList});
            print("✅ Successfully removed Wali with ID: $waliID from user: $userID");

          } else if (waliData is Map<String, dynamic>) {
            if (waliData["imamId"] == waliID) {
              await userDocRef.update({"WaliRequest": FieldValue.delete()});
              print("✅ Successfully removed the only Wali with ID: $waliID from user: $userID");
            } else {
              print("⚠️ Wali ID does not match ($waliID != ${waliData["imamId"]}), no changes made.");
            }
          } else {
            print("⚠️ Unexpected WaliRequest format.");
          }
        } else {
          print("⚠️ No waliRequest field found in user's document.");
        }
      } else {
        print("⚠️ User document does not exist.");
      }
    } catch (e) {
      print("❌ Error removing specific Wali: $e");
    }
  }



}
