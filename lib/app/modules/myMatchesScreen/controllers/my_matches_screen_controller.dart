import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../data/Model/Profiles.dart';
import '../../session_Management/sessionManagement.dart';  // Import your session manager

class MyMatchesScreenController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final sessionManager = SessionManager();  // Initialize session manager
  var matches = <Profile>[].obs;  // Observable list of Profile type
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    // _initializeUserSession();  // Fetch user ID and matches on init
  }
  Future<void> fetchMatches() async {
    isLoading.value = true; // Start loading

    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("User ID is null. Cannot fetch matches.");
        return;
      }

      final userDoc = await _firestore.collection('users').doc(userId).get();
      List<String> matchedByIds = List<String>.from(userDoc.data()?['matchedBy'] ?? []);

      if (matchedByIds.isNotEmpty) {
        final matchedProfilesSnapshot = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: matchedByIds)
            .get();

        matches.value = matchedProfilesSnapshot.docs.map((doc) => Profile.fromMap(doc.data(), doc.id)).toList();
      } else {
        matches.clear();
      }
    } catch (e) {
      print("Error fetching matches: $e");
    } finally {
      isLoading.value = false; // Stop loading after data is fetched
    }
  }
}
