import 'package:async/async.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../notificationservice/notificationService.dart';
import '../../session_Management/sessionManagement.dart';

class AllChatScreenController extends GetxController {
  //TODO: Implement AllChatScreenController
  var callRequests = <Map<String, dynamic>>[].obs;
  var immamCallRequests = <Map<String, dynamic>>[].obs; // Imam call requests

  var userNames = <String, String>{}.obs; // Map to store user IDs and names
  var usergender = <String, String>{}.obs; // Map to store user IDs and names
  var isLoading = true.obs; // Add loading indicator
  var loggeddInUserId = ''.obs; // Observable to store the logged-in user ID
  var loggeddInUsertype = ''.obs; // Observable to store the logged-in user ID
  var loggedInUserGender = ''.obs; // Store logged-in user gender
  final sessionManager = SessionManager();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var isImamCalls = false.obs; // Observable to track Imam Calls toggle state

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    fetchUserData(); // Fetch logged-in user data, including gender
    initializeStreams();

    // fetchCallRequests();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

// Initialize real-time streams

  /// Initialize streams for user and Imam call requests
  Future<void> initializeStreams() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      final usertype = session['userType'];

      if (userId == null || userId.isEmpty) {
        print("Error: No logged-in user ID found in session.");
        return;
      }

      loggeddInUserId.value = userId;
      loggeddInUsertype.value = usertype!;

      // Create streams for user call requests
      final userRequestsByStream = _firestore
          .collection('callRequests')
          .where('requestedBy', isEqualTo: userId)
          .snapshots();

      final userRequestsToStream = _firestore
          .collection('callRequests')
          .where('requestedTo', isEqualTo: userId)
          .snapshots();

      // Create streams for Imam call requests
      final imamRequestsByStream = _firestore
          .collection('ImmamCallRequests')
          .where('requestedBy', isEqualTo: userId)
          .snapshots();

      final imamRequestsToStream = _firestore
          .collection('ImmamCallRequests')
          .where('requestedTo', isEqualTo: userId)
          .snapshots();

      // Combine all streams
      final mergedUserStream =
          StreamGroup.merge([userRequestsByStream, userRequestsToStream]);
      final mergedImamStream =
          StreamGroup.merge([imamRequestsByStream, imamRequestsToStream]);

      // Listen to the user call requests stream
      mergedUserStream.listen((snapshot) async {
        final userCalls = <Map<String, dynamic>>[];
        for (var doc in snapshot.docs) {
          final data = doc.data();
          data['id'] = doc.id;
          userCalls.add(data);

          // Fetch user names for requestedBy and requestedTo
          await fetchUserName(data['requestedBy']);
          await fetchUserName(data['requestedTo']);
        }
        callRequests.value = userCalls;
      });

      // Listen to the Imam call requests stream
      mergedImamStream.listen((snapshot) async {
        final imamCalls = <Map<String, dynamic>>[];
        for (var doc in snapshot.docs) {
          final data = doc.data();
          data['id'] = doc.id;
          imamCalls.add(data);

          // Fetch user names for requestedBy and requestedTo
          await fetchUserName(data['requestedBy']);
          await fetchUserName(data['requestedTo']);
        }
        immamCallRequests.value = imamCalls;
      });
    } catch (e) {
      print("Error initializing streams: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchUserName(String userId) async {
    if (userNames.containsKey(userId)) return; // Skip if already fetched
    try {
      final userDoc = await _firestore.collection('users').doc(userId).get();
      if (userDoc.exists) {
        final data = userDoc.data();
        final name = data?['name'] ?? 'Unknown';
        userNames[userId] = name; // Update observable map
      }
    } catch (e) {
      print("Error fetching user details for ID $userId: $e");
    }
  }

  Future<void> fetchUserData() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      final userType = session['userType'];

      if (userId != null && userType != null) {
        final collection = userType == "Imam" ? 'imams' : 'users';
        final userDoc =
            await _firestore.collection(collection).doc(userId).get();

        if (userDoc.exists) {
          final userData = userDoc.data()!;
          loggedInUserGender.value =
              userData['gender'] ?? 'Unknown'; // Store logged-in user’s gender
          print("User document found $userData");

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

  Future<void> cancelCall(String callRequestId, {bool isImamCall = false}) async {
    try {
      final session = await sessionManager.getUserSession();
      final String? userId = session['userId'];

      if (userId == null || userId.isEmpty) {
        Get.snackbar("Error", "User ID is missing. Cannot cancel the call.");
        return;
      }

      // Determine which collection to use based on `isImamCall`
      final collectionName = isImamCall ? 'ImmamCallRequests' : 'callRequests';

      // Get the specific call request from Firestore
      final DocumentSnapshot callDoc = await _firestore.collection(collectionName).doc(callRequestId).get();

      if (!callDoc.exists) {
        Get.snackbar("Error", "Call request not found.");
        return;
      }

      final Map<String, dynamic>? callData = callDoc.data() as Map<String, dynamic>?;

      if (callData == null) {
        Get.snackbar("Error", "Invalid call data.");
        return;
      }

      final String requestedBy = callData['requestedBy'] ?? ''; // User who sent the request
      final String requestedTo = callData['requestedTo'] ?? ''; // User who received the request

      // Determine the opposite user (who should receive the notification)
      String oppositeUserId = (userId == requestedBy) ? requestedTo : requestedBy;

      if (oppositeUserId.isEmpty) {
        Get.snackbar("Error", "Could not determine the recipient of the cancellation notification.");
        return;
      }

      // Retrieve recipient's document from Firestore
      DocumentSnapshot userDoc = await _firestore.collection('users').doc(oppositeUserId).get();

      // ✅ Check if "deviceToken" exists in Firestore
      String? deviceToken;
      String? playerid;
      if (userDoc.exists && userDoc.data() != null) {
        Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
        deviceToken = userData.containsKey('deviceToken') ? userData['deviceToken'] : null;
        playerid = userData.containsKey('onesignal_player_id') ? userData['onesignal_player_id'] : null;
      }

      // Save cancellation details in a new collection `CanceledCalls`
      await _firestore.collection('CanceledCalls').add({
        'callRequestId': callRequestId,
        'canceledBy': userId,
        'timestamp': Timestamp.now(),
        ...callData, // Include original call data
      });

      // Delete the call request from Firestore
      await _firestore.collection(collectionName).doc(callRequestId).delete();

      // Remove the call request from the appropriate observable list
      if (isImamCall) {
        immamCallRequests.removeWhere((call) => call['id'] == callRequestId);
      } else {
        callRequests.removeWhere((call) => call['id'] == callRequestId);
      }

      // ✅ Create a cancellation notification **only for the opposite user**
      final notificationData = {
        'toUserId': oppositeUserId,
        'message': "A call request has been canceled.",
        'timestamp': FieldValue.serverTimestamp(),
        'status': 'callreqcanceled',
        'relatedCallRequestId': callRequestId, // Reference to the canceled call request
      };

      await _firestore.collection('Notifications').add(notificationData);
      print("✅ Cancellation notification created for user: $oppositeUserId");

      // ✅ Send push notification **only to the opposite user**
      if (deviceToken != null && deviceToken.isNotEmpty) {
        try {
          // await NotificationService().sendPushNotification(
          //   deviceToken,
          //   "Call Request Canceled ❌",
          //   "A call request to you has been canceled.",
          // );
          print("player id = $playerid");
          await NotificationService().sendOneSignalNotification(
            playerid.toString(),
              "A call request to you has been canceled.",
              "Call Request Canceled ❌",
            "home"
            // "A call request to you has been canceled.",
          );

          print("✅ Push notification sent to user: $oppositeUserId");
        } catch (e) {
          print("❌ Failed to send push notification: $e");
        }
      } else {
        print("⚠️ No device token found for user: $oppositeUserId. Push notification skipped.");
      }

      Get.snackbar("Success", "Call canceled successfully.",
          backgroundColor: Colors.green, colorText: Colors.white);

    } catch (e) {
      print("❌ Error canceling call: $e");
      Get.snackbar("Error", "Failed to cancel the call.",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }


  // Use loggedInUserGender for any gender-based logic
  bool isUserFemale() {
    return loggedInUserGender.value.toLowerCase() == 'female';
  }

  var isImmamCalls = true.obs;

}
