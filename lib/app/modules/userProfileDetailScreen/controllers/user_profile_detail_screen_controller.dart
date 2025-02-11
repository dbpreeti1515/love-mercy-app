import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../session_Management/sessionManagement.dart';

class UserProfileDetailScreenController extends GetxController {
  var user = {}.obs; // Store the user data
  var isLoading = true.obs;
  var membershipStatus = 'inactive'.obs; // New reactive variable for membership status
  final RxString userId = ''.obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final RxString loggedInUserName = ''.obs;
  final RxString loggedInUserGender = ''.obs;
  final RxString loggedInUserId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    userId.value = Get.arguments; // Get userId from arguments
    print("User ID123456: $userId");
    // userId = ""; // Get userId from arguments
    checkMembershipStatusAndFetchProfile(userId.value);
    fetchLoggedInUserData();
  }

  Future<void> fetchLoggedInUserData() async {
    try {
      final sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId != null) {
        final userDoc = await _firestore.collection('users').doc(userId).get();
        if (userDoc.exists) {
          final data = userDoc.data();
          if (data != null) {
            loggedInUserName.value = data['name'] ?? '';
            loggedInUserGender.value = data['gender'] ?? '';
            loggedInUserId.value = session['userId'] ?? '';
          }
        }
      } else {
        print("User ID not found in session.");
      }
    } catch (e) {
      print("Error fetching logged-in user data: $e");
    }
  }

  Future<void> checkMembershipStatusAndFetchProfile(String visitedUserId) async {
    try {
      final sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final loggedInUserId = session['userId'];

      if (loggedInUserId != null) {
        final loggedInUserDoc = await _firestore.collection('users').doc(loggedInUserId).get();

        if (loggedInUserDoc.exists) {
          final loggedInUserData = loggedInUserDoc.data();
          if (loggedInUserData != null) {
            membershipStatus.value = loggedInUserData['subscription_status'] ?? 'inactive';

            if (membershipStatus.value == 'active') {
              // Membership is active, fetch the profile details
              fetchUserProfile(visitedUserId);
            } else {
              // Membership is inactive, show a message
              isLoading.value = false;
              // Get.snackbar(
              //   'Access Denied',
              //   'Your membership plan is inactive. Please upgrade to view this profile.',
              //   backgroundColor: Colors.red,
              //   colorText: Colors.white,
              //   snackPosition: SnackPosition.BOTTOM,
              //   duration: Duration(seconds: 3),
              // );

              print("Membership is inactive. Profile cannot be shown.");
            }
          }
        }
      }
    } catch (e) {
      print("Error checking membership status: $e");
      isLoading.value = false;
    }
  }

  void fetchUserProfile(String userId) async {
    try {
      isLoading.value = true;
      final snapshot = await _firestore.collection('users').doc(userId).get();
      if (snapshot.exists) {
        user.value = snapshot.data() ?? {};
      } else {
        Get.snackbar(
          'Error',
          'User profile not found.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          duration: Duration(seconds: 3),
        );
      }
    } catch (e) {
      print("Error fetching user profile: $e");
      Get.snackbar(
        'Error',
        'Failed to fetch user profile.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    // Clear user data and reset loading state
    user.value = {};
    isLoading.value = true;
    userId.value = '';
    super.onClose();
  }
}
