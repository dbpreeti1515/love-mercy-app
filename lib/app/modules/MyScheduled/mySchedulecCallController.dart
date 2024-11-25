import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../session Management/sessionManagement.dart';

class MyschedulecallController extends GetxController {
  // Observable list to store scheduled calls
  var scheduledCalls = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs; // Loading indicator
  var loggedInUserName = ''.obs; // Store logged-in user gender
  var loggedInUserid = ''.obs; // Store logged-in user gender
  final sessionManager = SessionManager();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // This should be set to the current logged-in user's ID
  // final String userId = 'your_logged_in_user_id'; // Replace this with actual user ID fetching logic

  @override
  void onInit() {
    super.onInit();
    fetchUserData();
    fetchScheduledCalls();
  }

  // Fetch scheduled calls from Firebase
  Future<void> fetchScheduledCalls() async {
    isLoading.value = true; // Start loading
    try {
      final sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      // Fetch documents where user is either scheduledById, requestedById, or is the imam
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('ScheduledCalls')
          .where('scheduledById', isEqualTo: userId)
          .get();

      // Get additional results where the user is the `requestedById` or is the Imam (assume `imamId` field)
      QuerySnapshot requestedBySnapshot = await FirebaseFirestore.instance
          .collection('ScheduledCalls')
          .where('requestedById', isEqualTo: userId)
          .get();

      QuerySnapshot imamSnapshot = await FirebaseFirestore.instance
          .collection('ScheduledCalls')
          .where('ImamID', isEqualTo: userId)
          .get();

      // Combine all results into one list and map to a format suitable for the UI
      List<Map<String, dynamic>> combinedResults = [
        ...querySnapshot.docs.map((doc) => doc.data() as Map<String, dynamic>),
        ...requestedBySnapshot.docs.map((doc) => doc.data() as Map<String, dynamic>),
        ...imamSnapshot.docs.map((doc) => doc.data() as Map<String, dynamic>),
      ];

      // Update observable list
      scheduledCalls.assignAll(combinedResults);
      // fetchUserData();
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch scheduled calls: $e");
    }finally {
      isLoading.value = false; // Stop loading
    }

  }
  Future<void> fetchUserData() async {
    try {
      // Retrieve session details
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      final userType = session['userType'];

      // Update the logged-in user ID
      loggedInUserid.value = userId ?? '';

      // Verify userId and userType are available before proceeding
      if (userId != null && userType != null) {
        // Choose the correct collection based on userType
        final collection = userType.toLowerCase() == 'imam' ? 'imams' : 'users';

        // Fetch user document based on userType and userId
        final userDoc = await _firestore.collection(collection).doc(userId).get();

        if (userDoc.exists) {
          // Update the observable values based on document fields
          final userData = userDoc.data()!;
          loggedInUserName.value = userData['name'] ?? 'Unknown'; // Update username
        } else {
          print("User document not found in collection: $collection");
        }
      } else {
        print("User ID or User Type is missing from the session.");
      }
    } catch (e) {
      print("Error fetching user data: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
