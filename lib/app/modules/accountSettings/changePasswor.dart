import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../utils/AppColour.dart';
import '../../utils/appStyle.dart';

class Changepassword extends StatefulWidget {
  const Changepassword({super.key});

  @override
  State<Changepassword> createState() => _ChangepasswordState();
}

class _ChangepasswordState extends State<Changepassword> {
  // Controller for text fields
  final TextEditingController _currentPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // Firebase Auth instance
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Loading indicator state
  bool _isLoading = false;

  // Show password toggles
  bool _isCurrentPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // Change password method
  Future<void> _changePassword() async {
    setState(() {
      _isLoading = true; // Start loading
    });

    // Get the current user
    User? user = _auth.currentUser;

    if (user != null) {
      try {
        // Re-authenticate the user with their current password
        final AuthCredential credential = EmailAuthProvider.credential(
          email: user.email!,
          password: _currentPasswordController.text,
        );

        // Reauthenticate the user
        await user.reauthenticateWithCredential(credential);

        // If re-authentication is successful, update the password
        await user.updatePassword(_newPasswordController.text);

        // Success snackbar
        Get.snackbar('Success', 'Password updated successfully!',
            snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.green, colorText: Colors.white);
      } on FirebaseAuthException catch (e) {
        // Failure snackbar
        Get.snackbar('Error', e.message ?? 'Failed to update password.',
            snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
      }
    } else {
      // User not found
      Get.snackbar('Error', 'No user logged in.',
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
    }

    setState(() {
      _isLoading = false; // Stop loading
    });
  }

  // Password validation check
  String? _validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password cannot be empty';
    }
    if (password.length < 6) {
      return 'Password should be at least 6 characters long';
    }
    return null;
  }

  // Confirm password validation
  String? _validateConfirmPassword(String? confirmPassword) {
    if (confirmPassword != _newPasswordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  // Check if the new password matches the old password
  String? _validateNewPassword(String? newPassword) {
    if (newPassword == _currentPasswordController.text) {
      return 'New password cannot be the same as the current password';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Change Password", style: AppTextstyle.whitemid),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios),
          color: Colors.white,
        ),
        backgroundColor: kPrimaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Current Password
            TextField(
              controller: _currentPasswordController,
              obscureText: !_isCurrentPasswordVisible,
              decoration: InputDecoration(
                labelText: 'Current Password',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isCurrentPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _isCurrentPasswordVisible = !_isCurrentPasswordVisible;
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: 20),

            // New Password
            TextField(
              controller: _newPasswordController,
              obscureText: !_isNewPasswordVisible,
              decoration: InputDecoration(
                labelText: 'New Password',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isNewPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _isNewPasswordVisible = !_isNewPasswordVisible;
                    });
                  },
                ),
              ),
              // Validate the new password
              onChanged: (value) {
                setState(() {
                  // You can trigger additional logic here if necessary
                });
              },
            ),
            SizedBox(height: 20),

            // Confirm Password
            TextField(
              controller: _confirmPasswordController,
              obscureText: !_isConfirmPasswordVisible,
              decoration: InputDecoration(
                labelText: 'Confirm Password',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                    });
                  },
                ),
              ),
              // Validate confirm password
              onChanged: (value) {
                setState(() {
                  // You can trigger additional logic here if necessary
                });
              },
            ),
            SizedBox(height: 30),

            // Show loading or button
            _isLoading
                ? CircularProgressIndicator() // Show loading spinner
                : ElevatedButton(
              onPressed: () {
                // Validate if the new password is the same as the old password
                if (_newPasswordController.text == _currentPasswordController.text) {
                  Get.snackbar('Error', 'New password cannot be the same as the current password.',
                      snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
                }
                // Validate the password match
                else if (_newPasswordController.text != _confirmPasswordController.text) {
                  Get.snackbar('Error', 'Passwords do not match.',
                      snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
                } else if (_newPasswordController.text.isEmpty) {
                  Get.snackbar('Error', 'New password cannot be empty.',
                      snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
                } else {
                  _changePassword();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Change Password',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
