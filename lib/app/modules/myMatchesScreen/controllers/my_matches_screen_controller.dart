import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/homeScreen/controllers/home_screen_controller.dart';
import '../../../data/Model/Profiles.dart';
import '../../session_Management/sessionManagement.dart';  // Import your session manager

class MyMatchesScreenController extends GetxController {
  final homeController = HomeScreenController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final sessionManager = SessionManager();  // Initialize session manager
  var matches = <Profile>[].obs;  // Observable list of Profile type
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMatches();
    // _initializeUserSession();  // Fetch user ID and matches on init
  }
  Future<void> fetchMatches() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("User ID is null. Cannot fetch matches.");
        return;
      }

      // Get user document
      final userDoc = await _firestore.collection('users').doc(userId).get();
      Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>? ?? {};

      // Fetch matched user IDs from 'matches' field
      List<String> matchedUserIds = List<String>.from(userData['matches'] ?? []);

      if (matchedUserIds.isNotEmpty) {
        final matchedProfilesSnapshot = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: matchedUserIds)
            .get();

        matches.value = matchedProfilesSnapshot.docs
            .map((doc) => Profile.fromMap(doc.data(), doc.id))
            .toList();
      } else {
        matches.clear();
      }
    } catch (e) {
      print("❌ Error fetching matches: $e");
    }
    finally {
      isLoading.value = false;  // Stop loading
    }

  }
}
