import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inloveandmercy/app/modules/allImamScreen/views/all_imam_screen_view.dart';
import 'package:inloveandmercy/app/modules/homeScreen/views/home_screen_view.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'app/modules/allChatScreen/views/all_chat_screen_view.dart';
import 'app/modules/imammProfileDetailScreen/views/imamm_profile_detail_screen_view.dart';
import 'app/modules/searchProfile/views/search_profile_view.dart';
import 'app/modules/searchProfileScreen/SearchProfile.dart';
import 'app/utils/AppColour.dart';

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

class CustomNavigationBar extends StatefulWidget {
  final int initialIndex;

  CustomNavigationBar({this.initialIndex = 0});

  @override
  _CustomNavigationBarState createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {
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
          HomeScreenView(),
          SearchProfileVieww(),
          AllChatScreenView(),
          AllImamScreenView(), // Imam screen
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
          SvgPicture.asset(_selectedIndex != 1 ? Appimages.search : Appimages.searchactive, height: 30),
          SvgPicture.asset(_selectedIndex != 2 ? Appimages.vcallmeetinactive : Appimages.vcallmeetactive, height: 30),
          SvgPicture.asset(_selectedIndex != 3 ? Appimages.imamm : Appimages.imammactive, height: 30),
        ],
        onTap: (index) {
          navigateToTab(index);
        },
      ),
    );
  }
}

