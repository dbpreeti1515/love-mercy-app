import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/accountSettings/blockedUser.dart';
import 'package:inloveandmercy/app/modules/contactUs/contactUsScreen.dart';

import '../../utils/AppColour.dart';
import '../getStart/views/get_start_view.dart';
import '../session_Management/sessionManagement.dart';
import 'accountSettingsControllers.dart';
import 'changePasswor.dart';

class AccountSettings extends GetView<AccountSettingsController> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(centerTitle: false,
        backgroundColor: kPrimaryColor, // Purple background color as in the screenshot
        title: const Text(
          'Account Settings',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Get.back(); // Go back on arrow click
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildListItem(
              title: 'Change Password',
              onTap: () {
               Get.to(Changepassword());
              },
            ),
            _buildListItem(
              title: 'Deactivate Profile',
              subtitle: 'Temporarily hide your profile. Easily reactivate when you’re ready.',
              onTap: () async {
                final result = await Get.defaultDialog<bool>(
                  title: 'Confirm Deativetion',
                  middleText: 'Are you sure you want to deactivate your profile? This action cannot be undone.',
                  confirm: ElevatedButton(
                    onPressed: () => Get.back(result: true),
                    child: Text('Yes'),
                  ),
                  cancel: ElevatedButton(
                    onPressed: () => Get.back(result: false),
                    child: Text('No'),
                  ),
                );

                if (result == true) {
                  try {
                    final user = FirebaseAuth.instance.currentUser;

                    if (user == null) {
                      Get.snackbar('Error', 'User is not logged in.', snackPosition: SnackPosition.BOTTOM);
                      return;
                    }

                    final userId = user.uid;

                    // Delete from Firestore
                    await FirebaseFirestore.instance
                        .collection('users')
                        .doc(userId)
                        .delete();

                    // Delete from Authentication
                    await user?.delete();
                    await SessionManager().clearUserSession();

                    Get.offAll(() => GetStartView()); // Navigate to login or initial screen
                    Get.snackbar(
                      'Profile Deleted',
                      'Your account has been permanently deleted.',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  } catch (e) {
                    Get.snackbar(
                      'Error',
                      'Failed to delete account: $e',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  }
                  // Proceed with deletion
                }
              }
            ),
            _buildListItem(
              title: 'Delete Profile',
              subtitle: 'Permanently remove your profile and data from the app.',
              textColor: Colors.red,
              onTap: () async {
                final result = await Get.defaultDialog<bool>(
                  title: 'Confirm Deletion',
                  middleText: 'Are you sure you want to delete your profile? This action cannot be undone.',
                  confirm: ElevatedButton(
                    onPressed: () => Get.back(result: true),
                    child: Text('Yes'),
                  ),
                  cancel: ElevatedButton(
                    onPressed: () => Get.back(result: false),
                    child: Text('No'),
                  ),
                );

                if (result == true) {
                  try {
                    final user = FirebaseAuth.instance.currentUser;

                    if (user == null) {
                      Get.snackbar('Error', 'User is not logged in.', snackPosition: SnackPosition.BOTTOM);
                      return;
                    }

                    final userId = user.uid;

                    // Delete from Firestore
                    await FirebaseFirestore.instance
                        .collection('users')
                        .doc(userId)
                        .delete();

                    // Delete from Authentication
                    await user?.delete();
                    await SessionManager().clearUserSession();

                    Get.offAll(() => GetStartView()); // Navigate to login or initial screen
                    Get.snackbar(
                      'Profile Deleted',
                      'Your account has been permanently deleted.',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  } catch (e) {
                    Get.snackbar(
                      'Error',
                      'Failed to delete account: $e',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  }
                  // Proceed with deletion
                }
              },

            ),
            _buildListItem(
              title: 'Contact Us',
              onTap: () {
                Get.to(ContactScreen());
              },
            ), _buildListItem(
              title: 'Blocked User',
              onTap: () {
                Get.to(BlockedUser());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListItem({
    required String title,
    String? subtitle,
    Color textColor = Colors.black,
    required Function() onTap,
  }) {
    return Column(
      children: [
        ListTile(
          title: Text(
            title,
            style: TextStyle(color: textColor, fontSize: 16, fontWeight: FontWeight.w800),
          ),
          subtitle: subtitle != null
              ? Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              subtitle,
              style: TextStyle(color: Colors.grey),
            ),
          )
              : null,
          trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey),
          onTap: onTap,
        ),
        Divider(), // Add a divider between items
      ],
    );
  }
}
