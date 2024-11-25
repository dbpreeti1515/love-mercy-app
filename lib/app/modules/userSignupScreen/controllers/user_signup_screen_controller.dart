import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class UserSignupScreenController extends GetxController {
  // Reactive variables for checkbox states
  final termsAccepted = false.obs;
  final privacyPolicyAccepted = false.obs;
  var isLoading = false.obs;

  // Method to toggle the terms checkbox
  void toggleTermsAccepted() {
    termsAccepted.value = !termsAccepted.value;
  }

  // Method to toggle the additional terms checkbox
  void togglePrivacyAcceptedAccepted() {
    privacyPolicyAccepted.value = !privacyPolicyAccepted.value;
  }
  Future<bool> checkIfEmailExists(String email) async {
    try {
      await FirebaseAuth.instance.fetchSignInMethodsForEmail(email);
      return true; // Email is valid
    } catch (e) {
      if (e is FirebaseAuthException && e.code == 'invalid-email') {
        return false; // Invalid email format
      }
      return false; // Email does not exist
    }
  }
  Future<bool> sendVerificationEmail(User user) async {
    try {
      // Check if the user's email is already verified
      if (!user.emailVerified) {
        await user.sendEmailVerification(); // Send verification email
        print("Verification email sent.");
        return true; // Indicate success
      } else {
        print("Email already verified.");
        return false; // Indicate that no email was sent because it's already verified
      }
    } catch (e) {
      // Handle any errors that occur
      print("Error sending verification email: ${e.toString()}");
      return false; // Indicate failure
    }
  }



  Future<bool> checkIfEmailAlreadyRegistered(String email) async {
    try {
      // Check in Firebase Authentication
      final List<String> methods = await FirebaseAuth.instance.fetchSignInMethodsForEmail(email);
      if (methods.isNotEmpty) {
        return true; // Email is registered in Firebase Authentication
      }

      // Check in Firestore 'users' collection
      final userSnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('email', isEqualTo: email)
          .get();

      if (userSnapshot.docs.isNotEmpty) {
        return true; // Email is found in 'users' collection
      }

      // Check in Firestore 'imams' collection
      final imamSnapshot = await FirebaseFirestore.instance
          .collection('imams')
          .where('email', isEqualTo: email)
          .get();

      if (imamSnapshot.docs.isNotEmpty) {
        return true; // Email is found in 'imams' collection
      }

      return false; // Email is not found anywhere
    } catch (e) {
      print("Error checking email registration: $e");
      return false;
    }
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
