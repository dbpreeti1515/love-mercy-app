import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/contactUs/contactUsScreen.dart';

import '../../utils/AppColour.dart';
import 'accountSettingsControllers.dart';

class AccountSettings extends GetView<AccountSettingsController> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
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
                // Handle Change Password
              },
            ),
            _buildListItem(
              title: 'Deactivate Profile',
              subtitle: 'Temporarily hide your profile. Easily reactivate when you’re ready.',
              onTap: () {
                // Handle Deactivate Profile
              },
            ),
            _buildListItem(
              title: 'Delete Profile',
              subtitle: 'Permanently remove your profile and data from the app.',
              textColor: Colors.red,
              onTap: () {
                // Handle Delete Profile
              },
            ),
            _buildListItem(
              title: 'Contact Us',
              onTap: () {
                Get.to(ContactScreen());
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
