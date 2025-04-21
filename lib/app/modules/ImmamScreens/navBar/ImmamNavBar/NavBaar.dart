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
  final int initialIndex;

  ImmamNavigationBar({this.initialIndex = 0});

  @override
  _ImmamNavigationBarState createState() => _ImmamNavigationBarState();
}

class _ImmamNavigationBarState extends State<ImmamNavigationBar> {
  late int _selectedIndex;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _selectedIndex);
  }

  void navigateToTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NoSwipePageView(
        controller: _pageController,
        children: [
          ImmamHomeScreen(),
          ImmamnotificationScreen(),
          AllChatScreenView(),
          ImmamProfileScreen(),
        ],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: kPrimaryColor,
        buttonBackgroundColor: kPrimaryColor,
        height: 60,
        animationDuration: Duration(milliseconds: 300),
        items: <Widget>[
          SvgPicture.asset(_selectedIndex != 0 ? Appimages.home : Appimages.homeactive, height: 30),
          SvgPicture.asset(_selectedIndex != 1 ? Appimages.notificationActive : Appimages.notifictionInactive, height: 30),
          SvgPicture.asset(_selectedIndex != 2 ? Appimages.vcallmeetinactive : Appimages.vcallmeetactive, height: 30),
          SvgPicture.asset(_selectedIndex != 3 ? Appimages.profileInactive : Appimages.Profileactive, height: 30),
        ],
        onTap: (index) {
          navigateToTab(index);
        },
      ),
    );
  }
}
