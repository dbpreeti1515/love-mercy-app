import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/notificationScreen.dart';

import 'app/modules/myMatchesScreen/views/my_matches_screen_view.dart';

class CustomDrawer extends StatefulWidget {
  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.white, // Adjust based on your app's color scheme
            ),
            child: Image.asset(
              Appimages.meshgradient, // Your app logo or header image here
              height: h / 8,  // Reduced height
              width: w / 1.5,
            ),
          ),
          _buildDrawerItem(
            context,
            icon: SvgPicture.asset(Appimages.myMatches),
            text: 'My Matches',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MyMatchesScreenView(viewType: 'new_matches'), // For new matches
                ),
              );

              // Navigate to My Matches screen
            },
          ),
          _buildDrawerItem(
            context,
            icon: SvgPicture.asset(Appimages.partnerPreffrence),
            text: 'Partner Preferences',
            onTap: () {
              // Navigate to Partner Preferences screen
            },
          ),
          _buildDrawerItem(
            context,
            icon: SvgPicture.asset(Appimages.sheduleCalls),
            text: 'My Scheduled Calls',
            onTap: () {
              // Navigate to Scheduled Calls screen
            },
          ),
          _buildDrawerItem(
            context,
            icon: SvgPicture.asset(Appimages.partnerPreffrence),
            text: 'Notifications',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NotificationScreen(), // For new matches
                ),
              );

              // Navigate to Notifications screen
            },
          ),
          _buildDrawerItem(
            context,
            icon: SvgPicture.asset(Appimages.editprofile),
            text: 'Edit Profile',
            onTap: () {
              Get.toNamed('/profile-creation-screen');
              // Navigate to Edit Profile screen
            },
          ),
          _buildDrawerItem(
            context,
            icon: SvgPicture.asset(Appimages.privacyPolicy),
            text: 'Privacy Policy',
            onTap: () {
              Get.toNamed('/privacy-policy');
              // Navigate to Privacy Policy screen
            },
          ),
          _buildDrawerItem(
            context,
            icon: SvgPicture.asset(Appimages.AccountSetting),
            text: 'Account Settings',
            onTap: () {
              // Navigate to Account Settings screen
            },
          ),
          _buildDrawerItem(
            context,
            icon: SvgPicture.asset(Appimages.subcriptions),
            text: 'My Subscription',
            onTap: () {
              // Navigate to Subscription screen
            },
          ),
          _buildDrawerItem(
            context,
            icon: SvgPicture.asset(Appimages.logout),
            text: 'Logout',
            onTap: () {
              // Handle logout logic
              Get.toNamed('/usersigninscreen');
            },
          ),
        ],
      ),
    );
  }

  // Helper method to build individual drawer items
  Widget _buildDrawerItem(BuildContext context,
      {required Widget icon, required String text, required GestureTapCallback onTap}) {
    return ListTile(
      leading: icon,
      title: Text(
        text,
        style: TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(Icons.chevron_right), // Added arrow icon to the right
      onTap: onTap,
    );
  }
}
