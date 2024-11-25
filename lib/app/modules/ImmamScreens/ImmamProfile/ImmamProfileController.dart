import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../session_Management/sessionManagement.dart';

class ImamController extends GetxController {

  final sessionManager = SessionManager();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var loggedInUserName = ''.obs; // Store logged-in user gender
  var loggedInUserEmail = ''.obs; // Store logged-in user gender
  var loggedInUserid = ''.obs; // Store logged-in user gender
  var isLoading = true.obs;
  final RxString loggedInImmamProfilePic = ''.obs;

  void onInit() {
    super.onInit();

    fetchUserData();
    // reloadData();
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
        loggedInUserEmail.value = userData['email'] ?? 'Unknown';
        loggedInImmamProfilePic.value = userData['profileImageUrl'] ?? '';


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

// Add any controller-related logic here
}
