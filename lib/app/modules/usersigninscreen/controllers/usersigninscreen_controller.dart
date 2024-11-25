import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../utils/AppWidgets.dart';

class UsersigninscreenController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxBool isLoading = false.obs;

  Future<User?> signInUser(String email, String password, String selectedUserType) async {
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

      isLoading.value = false;
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      String errorMessage = e.code == 'user-not-found'
          ? 'No user found for this email.'
          : e.code == 'wrong-password'
          ? 'Incorrect password.'
          : 'Sign-in failed. Please try again.';

      MySnackBar.showError(title: 'Sign In Failed', message: errorMessage);
      return null;
    }
  }
}
