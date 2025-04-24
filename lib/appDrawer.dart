import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/accountSettings/accounSettingsScreen.dart';
import 'package:inloveandmercy/app/modules/partner/PartnerPrefrence.dart';
import 'package:inloveandmercy/app/modules/partner/PartnerPrefrenceController.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/notificationScreen.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'app/modules/MyScheduled/myScheduleCallScreen.dart';
import 'app/modules/myMatchesScreen/views/my_matches_screen_view.dart';
import 'app/modules/mySubcriptionScreen/views/my_subcription_screen_view.dart';
import 'app/modules/mySubcriptionScreen/views/subcribedPlan.dart';
import 'app/modules/profileCreationScreen/views/profile_creation_screen_view.dart';
import 'app/modules/session_Management/sessionManagement.dart';

class CustomDrawer extends StatefulWidget {
  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  final FirebaseAuth _auth = FirebaseAuth.instance; // Define _auth here

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Container(width: w/1.3,
      child: Drawer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Drawer Header (Logo)
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.white, // Adjust based on your app's color scheme
              ),
              child: Center( // Align logo at the center
                child: Image.asset(
                  Appimages.meshgradient, // Your app logo or header image here
                  height: h / 5,  // Adjusted height
                  width: w / 1.5,
                ),
              ),
            ),

            // Drawer Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: <Widget>[
                  _buildDrawerItem(
                    context,
                    icon: SvgPicture.asset(Appimages.myMatches, height: 24), // Adjust icon size as needed
                    text: 'My Marriage Matches',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyMatchesScreenView(), // For new matches
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: SvgPicture.asset(Appimages.partnerPreffrence, height: 24),
                    text: 'Partner Preferences',
                    onTap: () {
                      // Navigate to Partner Preferences screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PartnerprefrenceView(), // Navigate to Partner Preferences screen
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: SvgPicture.asset(Appimages.sheduleCalls, height: 24),
                    text: 'My Matrimonial Calls',
                    onTap: () {
                      Get.to(MyScheduleCallScreen());
                      // Navigate to Scheduled Calls screen
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: SvgPicture.asset(Appimages.notification, height: 24), // Corrected image for Notifications
                    text: 'Notifications',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NotificationScreen(), // Navigate to Notifications
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: SvgPicture.asset(Appimages.editprofile, height: 24),
                    text: 'Edit Matrimony Profile',
                      onTap: () async {
                        final sessionManager = SessionManager();
                        final session = await sessionManager.getUserSession();

                        final userId = session?['userId'] ?? '';
                        final userType = session?['userType'] ?? '';

                        if (userId.isNotEmpty) {
                          print("Navigating to ProfileCreationScreenView with userId: $userId");

                          Get.to(
                                () => ProfileCreationScreenView(),
                            arguments: {
                              'userId': userId,
                              'userType': userType,
                            },
                          );
                        } else {
                          print("Error: User ID is empty or session is null");
                          Get.snackbar(
                            "Error",
                            "Failed to retrieve user session. Please log in again.",
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                          );
                        }
                      },

                  ),
                  _buildDrawerItem(
                    context,
                    icon: SvgPicture.asset(Appimages.privacyPolicy, height: 24),
                    text: 'Privacy Policy',
                    onTap: () {
                      Get.toNamed('/privacy-policy');
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: SvgPicture.asset(Appimages.AccountSetting, height: 24),
                    text: 'Account Settings',
                    onTap: () {
                      Get.to(AccountSettings());
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: SvgPicture.asset(Appimages.subcriptions, height: 24),
                    text: 'My Matrimonial Subscription',
                    onTap: () {
                      // Navigate to Subscription screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyPlanView(), // Navigate to Subscription screen
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: SvgPicture.asset(Appimages.logout, height: 24),
                    text: 'Logout',
                    onTap: () async{
                      ZegoUIKitPrebuiltCallInvitationService().uninit();
                      await _removeDeviceToken();
                      await _logout();
                      // Get.toNamed('/usersigninscreen');
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Future<void> _removeDeviceToken() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      String currentToken = await OneSignal.User.pushSubscription.id.toString();

      if (currentToken != null) {
        DocumentReference userDocRef =
        FirebaseFirestore.instance.collection('users').doc(user.uid);

        // Retrieve the user document
        DocumentSnapshot userDoc = await userDocRef.get();

        // Check if the document contains the "deviceToken" field before accessing it
        if (userDoc.exists && userDoc.data() != null) {
          Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;

          if (userData.containsKey('onesignal_player_id')) {
            String? storedToken = userData['onesignal_player_id'];

            if (storedToken == currentToken) {
              await userDocRef.update({
                'onesignal_player_id': FieldValue.delete(),
              });

              print("✅ Current device token removed from Firestore.");
            } else {
              print("ℹ️ Stored token does not match the current device token. No action taken.");
            }
          } else {
            print("⚠️ 'deviceToken' field does not exist in Firestore document.");
          }
        } else {
          print("⚠️ User document does not exist.");
        }
      } else {
        print("⚠️ Failed to get current device token.");
      }
    }
  }


  // Helper method to build individual drawer items
  Widget _buildDrawerItem(BuildContext context, {required Widget icon, required String text, required GestureTapCallback onTap}) {
    return ListTile(
      leading: icon,
          title: Text(
        text,
        style: const TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(Icons.chevron_right), // Arrow icon on the right
      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0), // Adjust padding for better alignment
      onTap: onTap,
    );
  }
  // Function to log out the user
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
