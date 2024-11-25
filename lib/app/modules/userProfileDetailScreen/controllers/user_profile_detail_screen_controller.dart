import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../../utils/AppImages.dart';
import '../../session Management/sessionManagement.dart';

class UserProfileDetailScreenController extends GetxController {
  //TODO: Implement UserProfileDetailScreenController

  var user = {}.obs; // Store the user data
  var isLoading = true.obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final RxString loggedInUserName = ''.obs;
  final RxString loggedInUserGender = ''.obs;
  final RxString loggedInUserId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final userId = Get.arguments; // Get userId from arguments
    fetchUserProfile(userId);
    fetchLoggedInUserData();
  }
  Future<void> fetchLoggedInUserData() async {
    try {
      final SessionManager sessionManager = SessionManager();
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
  void fetchUserProfile(String userId) async {
    try {
      final snapshot = await FirebaseFirestore.instance.collection('users').doc(userId).get();
      if (snapshot.exists) {
        user.value = snapshot.data() ?? {};
      }
    } catch (e) {
      print("Error fetching user profile: $e");
    } finally {
      isLoading.value = false;
    }
  }
  @override
  void onClose() {
    // Clear user data and reset loading state
    user.value = {};
    isLoading.value = true;
    super.onClose();
  }
}
