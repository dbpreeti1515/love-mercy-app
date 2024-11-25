import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../data/Model/Profiles.dart';
import '../session Management/sessionManagement.dart';

class RecentProfileController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final sessionManager = SessionManager();
  var recentProfiles = <Profile>[].obs; // Ensure this is `Profile`
  var isLoading = true.obs;
  // String? currentUserId;

  @override
  void onInit() {
    super.onInit();
    // _initializeUserSession();
  }

  // Future<void> _initializeUserSession() async {
  //   try {
  //     final session = await sessionManager.getUserSession();
  //     currentUserId = session['userId'];
  //     if (currentUserId != null) {
  //       fetchRecentViews();
  //     } else {
  //       print("User ID not found in session.");
  //     }
  //   } catch (e) {
  //     print("Error initializing user session: $e");
  //   }
  // }

  // Fetch recent views for the current user
  void fetchRecentViews() async {
    // if (currentUserId == null) return;

    isLoading(true);
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      final querySnapshot = await _firestore
          .collection('users')
          .where('recentViews', arrayContains: userId)
          .get();

      recentProfiles.value = querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        // Use `Profile.fromMap` to map data
        return Profile.fromMap(data, doc.id);
      }).toList();
    } catch (e) {
      print("Error fetching recent views: $e");
    } finally {
      isLoading(false);
    }
  }

  int calculateAge(DateTime birthDate) {
    final today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month || (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }
}
