import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/ImmamScreens/Addavailability/imaamAvailabilitySlotScreen.dart';
import 'package:inloveandmercy/app/modules/accountSetting/notificationSettings.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/notificationScreen.dart';

import '../../PrivacyPolicy/views/privacy_policy_view.dart';
import '../../accountSettings/accounSettingsScreen.dart';
import '../../getStart/views/get_start_view.dart';
import '../../imammProfileDetailScreen/views/imamm_profile_detail_screen_view.dart';
// import '../../login.dart';
import '../../session Management/sessionManagement.dart';
import '../ProfileCreation/ImmamProfileCreation.dart';

class ImmamProfileScreen extends GetView<ImmamProfileController> {
  @override
  final FirebaseAuth _auth = FirebaseAuth.instance; // Define _auth here

  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: h / 30),
              _buildProfileHeader(h, w),
              SizedBox(height: h / 40),
              _buildMenuOptions(h, w),
              // SizedBox(height: h/10,)
            ],
          ),
        ),
      ),
    );
  }

  // Profile header containing the image, name, and email
  Widget _buildProfileHeader(double h, double w) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: h / 12,
              backgroundImage: AssetImage(Appimages.ImammProfile), // Replace with your image asset
            ),
            Positioned(
              bottom: 0,
              right: 10,
              child: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.edit, size: 18, color: Colors.black),
              ),
            ),
          ],
        ),
        SizedBox(height: h / 40),
        Text(
          "Hello Imam Ahmed Ali",
          style: AppTextstyle.blackmid17,
        ),
        SizedBox(height: 5),
        Text(
          "imam.ahmed@gmail.com",
          style: AppTextstyle.greysmall20,
        ),
      ],
    );
  }

  // Menu options for the profile page
  Widget _buildMenuOptions(double h, double w) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      margin: EdgeInsets.symmetric(horizontal: 16), // Add margin for spacing from edges
      decoration: BoxDecoration(
        color: Colors.white, // Background color of the container
        borderRadius: BorderRadius.circular(12), // Rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1), // Shadow color
            spreadRadius: 2, // Spread of the shadow
            blurRadius: 5, // Blur radius for the shadow
            offset: Offset(0, 3), // Offset in x and y directions
          ),
        ],
        border: Border.all(color: Colors.grey.shade300, width: 1), // Add border color and width
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Ensures Column takes minimum height needed
        children: [
          _buildMenuItem(Icons.calendar_month, "Edit My Calendar", () {
            Get.to(ImaamAvailabilityScreen());
            // Handle Edit My Calendar tap
          }),
          _buildMenuItem(Icons.person_outline, "Edit Profile", () {
            Get.to(ImmamProfileCreationScreen());

            // Handle Edit Profile tap
          }),
          _buildMenuItem(Icons.settings_outlined, "Account Settings", () {
            // Get.to(LoginScreen());
            Get.to(AccountSettings());
            // Handle Account Settings tap
          }),
          _buildMenuItem(Icons.notifications_none_outlined, "Notifications", () {
            Get.to(NotificationSettings());
            // Handle Notifications tap
          }),
          _buildMenuItem(Icons.privacy_tip_outlined, "Privacy Policy", () {
            Get.to(PrivacyPolicyView());
            // Handle Privacy Policy tap
          }),
          _buildMenuItem(Icons.logout, "Logout", () async{
            // Get.to(GetStartView());
            _logout();

            // Handle Logout tap
          }),
        ],
      ),
    );
  }

  // Helper method to create each menu item
  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(title,style: AppTextstyle.blackmid,),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black),
      onTap: onTap,
    );
  }
  Future<void> _logout() async {
    try {
      await _auth.signOut();
      Get.offAllNamed('/get-start'); // Navigate to sign-in screen after logout
      await SessionManager().clearUserSession();

    } catch (e) {
      Get.snackbar(
        'Logout Failed',
        'An error occurred while logging out. Please try again.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

}

class ImmamProfileController extends GetxController {
  // Add any controller-related logic here
}
