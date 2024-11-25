import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inloveandmercy/app/modules/ImmamScreens/HomeScreen/ImmamHomeScreen.dart';
import 'package:inloveandmercy/app/modules/allImamScreen/views/all_imam_screen_view.dart';
import 'package:inloveandmercy/app/modules/homeScreen/views/home_screen_view.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';

import '../../../../../notificationScreen.dart';
import '../../../../utils/AppColour.dart';
import '../../../allChatScreen/views/all_chat_screen_view.dart';
import '../../../imammProfileDetailScreen/views/imamm_profile_detail_screen_view.dart';
import '../../../searchProfileScreen/SearchProfile.dart';
import '../../ImmamMeetings/ImmamMeetingsScreen.dart';
import '../../ImmamNotification/ImmamNotification.dart';
import '../../ImmamProfile/ImmamProfileScreen.dart';

// Custom class to disable swipe
class NoSwipePageView extends StatelessWidget {
  final PageController controller;
  final List<Widget> children;

  NoSwipePageView({required this.controller, required this.children});

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: controller,
      physics: NeverScrollableScrollPhysics(), // Disable swipe gestures
      children: children,
    );
  }
}

class ImmamNavigationBar extends StatefulWidget {
  @override
  _ImmamNavigationBarState createState() => _ImmamNavigationBarState();
}

class _ImmamNavigationBarState extends State<ImmamNavigationBar> {
  int _selectedIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // List of screens to navigate, using the imported classes
  final List<Widget> _screens = [
    ImmamHomeScreen(),
    ImmamnotificationScreen(),    // ImammNotificationScreen(),
    AllChatScreenView(),
    // ImmamMeetings(),
    ImmamProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.jumpToPage(index); // No animation for direct jump
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NoSwipePageView(
        controller: _pageController,
        children: _screens,
      ),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent, // Avoid overlapping background
        color: kPrimaryColor, // Customize as per your theme color
        buttonBackgroundColor: kPrimaryColor, // Separate button background color for clarity
        height: 60, // Adjust height if needed
        animationDuration: Duration(milliseconds: 300),
        items: <Widget>[
          SvgPicture.asset(_selectedIndex != 0 ? Appimages.home : Appimages.homeactive, height: 30),
          SvgPicture.asset(_selectedIndex != 1 ? Appimages.notificationActive : Appimages.notifictionInactive, height: 30),
          SvgPicture.asset(_selectedIndex != 2 ? Appimages.vcallmeetinactive : Appimages.vcallmeetactive, height: 30),
          SvgPicture.asset(_selectedIndex != 3 ? Appimages.profileInactive : Appimages.Profileactive, height: 30),
        ],
        onTap: (index) {
          _onItemTapped(index); // Navigate to selected page
        },
      ),
    );
  }
}
