import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/ImmamScreens/Addavailability/imaamAvailabilitySlotScreen.dart';
import 'package:inloveandmercy/app/modules/accountSetting/notificationSettings.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

import '../../PrivacyPolicy/views/privacy_policy_view.dart';
import '../../accountSettings/accounSettingsScreen.dart';
import '../../getStart/views/get_start_view.dart';
import '../../imammProfileDetailScreen/views/imamm_profile_detail_screen_view.dart';
// import '../../login.dart';
import '../../session_Management/sessionManagement.dart';
import '../ProfileCreation/ImmamProfileCreation.dart';
import '../ProfileCreation/ImmamProfileCreationController.dart';
import 'ImmamProfileController.dart';

class ImmamProfileScreen extends GetView<ImamController> {
  @override
  final FirebaseAuth _auth = FirebaseAuth.instance; // Define _auth here

  Widget build(BuildContext context) {
    final h = MediaQuery
        .of(context)
        .size
        .height;
    final w = MediaQuery
        .of(context)
        .size
        .width;
    Get.put(ImamController());
    controller.fetchUserData();

    return Scaffold(
      appBar: AppBar(centerTitle: true,
        backgroundColor: kPrimaryColor,
        automaticallyImplyLeading: false,
        title: Text("Profile", style: AppTextstyle.whitesmall),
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
            Obx(() {
              if (controller.loggedInImmamProfilePic.isEmpty) {
                // Show asset image if the URL is empty
                return CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(Appimages.ImammProfile),
                );
              } else {
                // Show loader until the network image is fully loaded
                return CircleAvatar(
                  radius: 75,
                  child: ClipOval(
                    child: Image.network(
                      controller.loggedInImmamProfilePic.value,
                      fit: BoxFit.fill,
                      width: 150,
                      // Adjust according to CircleAvatar radius
                      height: 150,
                      loadingBuilder: (BuildContext context, Widget child,
                          ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) {
                          return child; // Image is fully loaded
                        } else {
                          return Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                  (loadingProgress.expectedTotalBytes ?? 1)
                                  : null,
                            ),
                          );
                        }
                      },
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback to asset image in case of error
                        return Image.asset(
                          Appimages.ImammProfile,
                          fit: BoxFit.cover,
                          width: 60,
                          height: 60,
                        );
                      },
                    ),
                  ),
                );
              }
            }),

          ],
        ),
        SizedBox(height: h / 40),
        Obx(() {
          // Wrap the text in Obx to listen to the reactive variables
          return Text(
            "Hello ${controller.loggedInUserName.value}",
            // Use `.value` to access the reactive variable
            style: AppTextstyle.blackmid17,
          );
        }),
        SizedBox(height: 5),
        Obx(() {
          // Wrap the email text in Obx to listen to the reactive variable
          return Text(
            "${controller.loggedInUserEmail.value}",
            // Use `.value` here as well
            style: AppTextstyle.greysmall20,
          );
        }),
      ],
    );
  }


  // Menu options for the profile page
  Widget _buildMenuOptions(double h, double w) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      margin: EdgeInsets.symmetric(horizontal: 16),
      // Add margin for spacing from edges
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
        border: Border.all(color: Colors.grey.shade300,
            width: 1), // Add border color and width
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        // Ensures Column takes minimum height needed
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
          _buildMenuItem(
              Icons.notifications_none_outlined, "Notifications", () {
            // Get.to(NotificationSettings());
            // Handle Notifications tap
          }),
          _buildMenuItem(Icons.privacy_tip_outlined, "Privacy Policy", () {
            Get.to(PrivacyPolicyView());
            // Handle Privacy Policy tap
          }),
          _buildMenuItem(Icons.logout, "Logout", () async {
            // Get.to(GetStartView());

            // await _removeDeviceToken();
            await _logout();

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
      title: Text(title, style: AppTextstyle.blackmid,),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black),
      onTap: onTap,
    );
  }

  Future<void> _logout() async {
    Get.defaultDialog(
      title: "Confirm Logout",
      middleText: "Are you sure you want to log out?",
      backgroundColor: Colors.white,
      titleStyle: TextStyle(fontWeight: FontWeight.bold),
      middleTextStyle: TextStyle(fontSize: 16),
      textCancel: "Cancel",
      textConfirm: "Logout",
      confirmTextColor: Colors.white,
      buttonColor: kPrimaryColor,
      onConfirm: () async {
        try {
          // Attempt to remove device token, but continue even if it fails
          try {
            await _removeDeviceToken();
          } catch (e) {
            print("⚠️ Error removing device token: $e");
          }

          await _auth.signOut();
          await SessionManager().clearUserSession();

          // Ensure '/get-start' is a valid route
          Get.offAllNamed('/get-start');
        } catch (e) {
          Get.snackbar(
            'Logout Failed',
            'An error occurred while logging out. Please try again.',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      },
      onCancel: () {}, // No action on cancel
    );
  }

  Future<void> _removeDeviceToken() async {
    try {
      // Get the current user
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        // Get the current device's FCM token safely
        String? currentToken = OneSignal.User.pushSubscription.id?.toString();

        if (currentToken != null && currentToken.isNotEmpty) {
          DocumentReference userDocRef =
          FirebaseFirestore.instance.collection('imams').doc(user.uid);

          // Retrieve the existing device token
          DocumentSnapshot userDoc = await userDocRef.get();
          String? storedToken = userDoc.get('onesignal_player_id');

          if (storedToken != null && storedToken == currentToken) {
            // Remove the token only if it matches the current one
            await userDocRef.update({
              'onesignal_player_id': FieldValue.delete(),
            });

            print("✅ Current device token removed from Firestore.");
          } else {
            print("ℹ️ Stored token does not match the current device token. No action taken.");
          }
        } else {
          print("⚠️ OneSignal token is null or empty. Skipping token removal.");
        }
      }
    } catch (e) {
      print("⚠️ Error removing device token: $e");
    }
  }

}
