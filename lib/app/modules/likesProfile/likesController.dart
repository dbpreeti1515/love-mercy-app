import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/homeScreen/controllers/home_screen_controller.dart';

import '../../data/Model/Profiles.dart';
import '../session_Management/sessionManagement.dart';

class MyLikesScreenController extends GetxController {
  final homeController = HomeScreenController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final sessionManager = SessionManager();  // Initialize session manager
  var likes = <Profile>[].obs;  // Observable list of Profile type
  var Profilelikesme = <Profile>[].obs;  // Observable list of Profile type
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchLikes();
    fetchInterestShown();
    // _initializeUserSession();  // Fetch user ID and matches on init
  }
  Future<void> fetchLikes() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("User ID is null. Cannot fetch liked profiles.");
        return;
      }

      // Fetch the logged-in user's document
      final userDoc = await _firestore.collection('users').doc(userId).get();

      // Get the list of liked profile IDs
      List<String> likedProfileIds = List<String>.from(
          userDoc.data()?['likedProfiles'] ?? []);

      if (likedProfileIds.isNotEmpty) {
        // Fetch profiles of users that the logged-in user has liked
        final likedProfilesSnapshot = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: likedProfileIds)
            .get();

        likes.value = likedProfilesSnapshot.docs.map((doc) =>
            Profile.fromMap(doc.data(), doc.id)).toList();
        print("Liked Profiles: $likes");
      } else {
        likes.clear();
      }
    } catch (e) {
      print("Error fetching liked profiles: $e");
    } finally {
      isLoading.value = false;  // Stop loading
    }

  }

  Future<void> fetchInterestShown() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("User ID is null. Cannot fetch liked profiles.");
        return;
      }

      // Fetch the logged-in user's document
      final userDoc = await _firestore.collection('users').doc(userId).get();

      // Get the list of users who liked the logged-in user
      List<String> likedByIds = List<String>.from(userDoc.data()?['likedBy'] ?? []);

      if (likedByIds.isNotEmpty) {
        // Fetch details of users who liked the logged-in user
        final likedProfilesSnapshot = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: likedByIds)
            .get();

        // Update Profilelikesme with the fetched data
        Profilelikesme.value = likedProfilesSnapshot.docs
            .map((doc) => Profile.fromMap(doc.data(), doc.id))
            .toList();

        print("✅ Profiles that liked me: ${Profilelikesme.length}");
      } else {
        Profilelikesme.clear();
        print("ℹ️ No users have liked this profile yet.");
      }
    } catch (e) {
      print("❌ Error fetching liked me data: $e");
    }
    finally{
      isLoading.value = false;
    }
  }
}
