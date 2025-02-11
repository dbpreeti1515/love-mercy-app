import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../utils/AppWidgets.dart';

class UsersigninscreenController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxBool isLoading = false.obs;

  Future<User?> signInUser(String email, String password, String selectedUserType, String deviceToken, String playerToken) async {
    isLoading.value = true;

    try {
      // Determine the correct Firestore collection based on selectedUserType
      String collection = selectedUserType == 'Imam' ? 'imams' : 'users';

      // Fetch the user document based on email in the correct collection
      QuerySnapshot query = await _firestore
          .collection(collection)
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      // If the user is not found in the expected collection, show error and stop sign-in
      if (query.docs.isEmpty) {
        isLoading.value = false;
        MySnackBar.showError(
          title: 'Sign In Failed',
          message: 'No user found in the $selectedUserType account for this email.',
        );
        return null;
      }

      // Proceed with Firebase authentication if user is found in the correct collection
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = userCredential.user;
      if (user != null) {
        // 🔥 Save deviceToken in Firestore based on user type
        await _firestore.collection(collection).doc(user.uid).update({
          'deviceToken': deviceToken,
          'onesignal_player_id':playerToken
        });
        print("[DEBUG] Device Token saved in Firestore for $selectedUserType.");
      }

      isLoading.value = false;
      return user;
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      String errorMessage = e.code == 'user-not-found'
          ? 'No user found for this email.'
          : e.code == 'wrong-password'
          ? 'Incorrect password.'
          : 'Sign-in failed. Please try again.';

      MySnackBar.showError(title: 'Sign In Failed', message: errorMessage);
      return null;
    } catch (error) {
      isLoading.value = false;
      print("[ERROR] Failed to sign in: $error");
      MySnackBar.showError(title: 'Sign In Failed', message: 'Something went wrong. Please try again.');
      return null;
    }
  }
}
