import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/otpinputscrenn/views/otpinputscrenn_view.dart';
import 'Model/ImmamModel.dart';
import 'Model/userSignupModel.dart';
int? _resendToken; // Store the resend token here

class SignupService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String? _verificationId;
  String? contactNumber;
  var isLoading = false.obs; // Observable to control loading overlay

  Future<void> signUpUser({
    required String name,
    required String email,
    required String contactNumber,
    required String password,
    required String userType,
    required String deviceToken,
    required String playerToken,
    required BuildContext context,
  }) async {
    isLoading.value = true; // Show loading overlay
    try {
      final List<String> signInMethods = await _auth.fetchSignInMethodsForEmail(email);
      if (signInMethods.isNotEmpty) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Signup Error"),
              content: Text("This email is already in use. Please use a different email."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text("OK"),
                ),
              ],
            );
          },
        );
        return;
      }

      await _auth.verifyPhoneNumber(
        phoneNumber: contactNumber,
        timeout: const Duration(seconds: 60),
        verificationCompleted: (PhoneAuthCredential credential) async {
          print("Auto verification attempted — skipped intentionally.");
          // await _auth.signInWithCredential(credential);
          // print("Phone number automatically verified and user signed in.");
        },
        verificationFailed: (FirebaseAuthException e) {
          print('Phone number verification failed: ${e.message}');
          Get.snackbar(
            "Invalid Phone Number",
            "The phone number entered is invalid. Please enter a valid phone number in E.164 format.",
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
          );
        },
        codeSent: (String verificationId, int? resendToken) {
          verificationId = verificationId; // Save verification ID
          _resendToken = resendToken; // Save resend token
          Get.off(() => OtpinputscrennView(), arguments: {
            'name': name,
            'email': email,
            'contactNumber': contactNumber,
            'password': password,
            'userType': userType,
            'verificationId': verificationId,
            'deviceToken' : deviceToken,
            'onesignal_player_id' :playerToken,
          });
          print('Verification ID stored: $verificationId');
        },
        codeAutoRetrievalTimeout: (String verificationId,) {
          _verificationId = verificationId;
          // _resendToken = resendToken; // Save resend token

        },
      );
    } on FirebaseAuthException catch (e) {
      print('Error during signup or phone number verification: $e');
      Get.snackbar(
        "Signup Error",
        e.message ?? "An unexpected error occurred.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }finally {
      isLoading.value = false; // Hide loading overlay
    }
  }
  Future<String?> verifyOTPAndCreateUser({
    required String otp,
    required String name,
    required String email,
    required String contactNumber,
    required String password,
    required String userType,
    required String verificationId,
    required String deviceToken,
    required String playerid
  }) async {
    isLoading.value = true; // Show loading overlay
    try {
      if (verificationId.isEmpty) {
        throw Exception("Verification ID is not available. Please request a new OTP.");
      }

      // Verify OTP and sign in
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otp,
      );
      await _auth.signInWithCredential(credential);

      // Create user in Firebase
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      String uid = userCredential.user!.uid;

      // Check user type and create the corresponding model
      if (userType.toLowerCase() == 'imam') {
        ImamModel newUser = ImamModel(
          uid: uid,
          name: name,
          email: email,
          contactNumber: contactNumber,
          userType: userType,
          status: 'active',
          profileStatus: 'Incomplete',
          deviceToken : playerid,

          // Add other Imam-specific fields here if needed
        );
        await saveUserData(newUser);
      } else {
        UserModel newUser = UserModel(
          uid: uid,
          name: name,
          email: email,
          contactNumber: contactNumber,
          userType: userType,
          govt_Idstatus: 'Not verify',
          profileStatus: 'Incomplete',
            deviceToken: playerid
        );
        await saveUserData(newUser);
      }

      print('User signed up and added to Firestore successfully');
      return uid;
    } on FirebaseAuthException catch (e) {
      // Handle Firebase-specific errors
      if (e.code == 'email-already-in-use') {
        Get.snackbar(
          'Signup Error',
          'The email address is already in use by another account.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        print('Error during OTP verification: ${e.message}');
        Get.snackbar(
          'Verification Error',
          e.message ?? 'An error occurred during verification. Please try again.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
      return null;
    } catch (e) {
      // Handle any other errors
      print('Unexpected error: ${e.toString()}');
      Get.snackbar(
        'Verification Error',
        'An unexpected error occurred. Please try again.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    } finally {
      isLoading.value = false; // Hide loading overlay
    }
  }

  Future<void> resendOtp(String contactNumber) async {
    try {
      isLoading.value = true;
      print("Resending OTP for number: $contactNumber");

      await _auth.verifyPhoneNumber(
        phoneNumber: contactNumber,
        timeout: const Duration(seconds: 60),
        forceResendingToken: _resendToken,

        // 👇 IGNORE auto-verification
        verificationCompleted: (PhoneAuthCredential credential) async {
          print("⚠️ Auto verification triggered during resend (ignored to enforce manual entry).");
        },

        verificationFailed: (FirebaseAuthException e) {
          print('Phone number verification failed: ${e.message}');
          Get.snackbar(
            'Verification Error',
            'Failed to resend OTP. ${e.message}',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
          );
        },

        codeSent: (String verificationId, int? newResendToken) {
          _verificationId = verificationId;
          _resendToken = newResendToken;
          print('✅ New Verification ID: $verificationId');
          print('✅ New Resend Token: $newResendToken');

          Get.snackbar(
            'OTP Resent',
            'A new OTP has been sent to your phone number.',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        },

        codeAutoRetrievalTimeout: (String verificationId) {
          _verificationId = verificationId;
          print("⏰ Auto retrieval timeout. Verification ID: $verificationId");
        },
      );
    } catch (e) {
      print("❌ Error in resendOtp: $e");
      Get.snackbar(
        'Error',
        'Failed to resend OTP. Please try again later.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Function to save user data based on userType
  Future<void> saveUserData(dynamic user) async {
    String collectionName = user is ImamModel ? 'imams' : 'users';

    await _firestore.collection(collectionName).doc(user.uid).set({
      ...user.toMap(),
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
