import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../session Management/sessionManagement.dart';

class ImmamHomeController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final RxString loggedInImmamName = ''.obs;
  final RxString loggedInImmamAddress = ''.obs;
  final RxString loggedInImmamId = ''.obs;
  final RxString loggedInImmamProfilePic = ''.obs;
  var isLoading = true.obs;
  var scheduledCalls = <Map<String, dynamic>>[].obs;

  // Observable list to hold availability slot data
  var availabilitySlots = <Map<String, dynamic>>[].obs;
  // Separate lists for each session type
  var selectedSession = '30 Minute Session'.obs;
  var loggedInUserName = ''.obs; // Store logged-in user gender
  var loggedInUserid = ''.obs; // Store logged-in user gender
  final sessionManager = SessionManager();
  var thirtyMinConsultations = <Map<String, dynamic>>[].obs;
  var fiftyMinConsultations = <Map<String, dynamic>>[].obs;
  var waliConsultations = <Map<String, dynamic>>[].obs;
  // Fetch scheduled calls from Firebase
  Future<void> fetchScheduledCalls() async {
    isLoading.value = true; // Start loading
    try {
      final sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      // loggedInUserid. = session['userId'];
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

  // var scheduledCalls = [
  //   {
  //     'name': 'Fatima Rahman',
  //     'role': 'You requested this call',
  //     'date': '2 July, 2024',
  //     'time': '10:00 AM - 10:30 AM EST',
  //     'participants': ['Fatima Rahman', 'Imam', '4 others'],
  //     'initial': 'F',
  //     'canStart': true,
  //   },
  //   {
  //     'name': 'Aisha Malik',
  //     'role': 'Aisha requested this call',
  //     'date': '1 July, 2024',
  //     'time': '03:00 PM - 04:00 PM EST',
  //     'participants': ['Fatima Rahman', 'Imam', '4 others'],
  //     'initial': 'A',
  //     'canStart': true,
  //   },
  // ].obs;
  // Method to update selected session
  void updateSelectedSession(String session) {
    selectedSession.value = session;
  }
  Future<void> fetchLoggedInUserData() async {
    try {
      final SessionManager sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId != null) {
        final userDoc = await _firestore.collection('imams').doc(userId).get();
        if (userDoc.exists) {
          final data = userDoc.data();
          if (data != null) {
            loggedInImmamName.value = data['name'] ?? '';
            loggedInImmamAddress.value = data['location'] ?? '';
            loggedInImmamId.value = session['userId'] ?? '';
            loggedInImmamProfilePic.value = data['profilePictureUrl'] ?? '';

            if (data.containsKey('availability_slots') && data['availability_slots'] is List) {
              availabilitySlots.value = List<Map<String, dynamic>>.from(data['availability_slots']);

              // Separate slots based on duration and service type
              thirtyMinConsultations.value = availabilitySlots.where((slot) =>
              slot['duration'] == 30 && slot['serviceType'] == 'Premarital Consultation'
              ).toList();

              fiftyMinConsultations.value = availabilitySlots.where((slot) =>
              slot['duration'] == 50 && slot['serviceType'] == 'Premarital Consultation'
              ).toList();

              waliConsultations.value = availabilitySlots.where((slot) =>
              slot['serviceType'] == 'Wali'
              ).toList();
            }
          }
        }
      }
    } catch (e) {
      print("Error fetching logged-in user data: $e");
    } finally {
      isLoading.value = false;
    }
  }
  @override
  void onInit() {
    super.onInit();
    fetchLoggedInUserData();
    fetchScheduledCalls();
  }
  Future<void> reloadData() async {
    isLoading.value = true;
    await  fetchLoggedInUserData();// Reload all data

    isLoading.value = false;
  }
  @override
  void onReady() {
    super.onReady();
    fetchLoggedInUserData(); // Refresh data when the page is fully ready
  }
}
