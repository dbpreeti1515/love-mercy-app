import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inloveandmercy/app/modules/allImamScreen/views/all_imam_screen_view.dart';
import 'package:inloveandmercy/app/modules/homeScreen/views/home_screen_view.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'app/modules/allChatScreen/views/all_chat_screen_view.dart';
import 'app/modules/searchProfile/views/search_profile_view.dart';
import 'app/utils/AppColour.dart';

class CustomNavigationBar extends StatefulWidget {
  @override
  _CustomNavigationBarState createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {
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
    HomeScreenView(),
    // Add other views here for other tabs
    // Example: SearchScreenView(), ChatScreenView(), etc.
    SearchProfileView(),
    AllChatScreenView(),
    AllImamScreenView(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        children: _screens,
      ),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent, // Avoid overlapping background
        color: kPrimaryColor, // Customize as per your theme color
        buttonBackgroundColor: kPrimaryColor, // Separate button background color for clarity
        height: 60, // Adjust height if needed
        animationDuration: Duration(milliseconds: 300),
        items: <Widget>[
          SvgPicture.asset(_selectedIndex !=0? Appimages.home:Appimages.homeactive, height: 30, ),

          SvgPicture.asset( _selectedIndex !=1?  Appimages.search:Appimages.searchactive, height: 30, ),
          SvgPicture.asset(_selectedIndex !=2? Appimages.chat:Appimages.chatactive, height: 30,),
          SvgPicture.asset(_selectedIndex!=3 ?Appimages.imamm:Appimages.imammactive, height: 30, ),
          // Icon(Icons.home, size: 30, color: _selectedIndex == 0 ? Colors.purple : Colors.grey),
          // Icon(Icons.search, size: 30, color: _selectedIndex == 1 ? Colors.purple : Colors.grey),
          // Icon(Icons.chat, size: 30, color: _selectedIndex == 2 ? Colors.purple : Colors.grey),
          // Icon(Icons.rice_bowl_outlined, size: 30, color: _selectedIndex == 3 ? Colors.purple : Colors.grey),
        ],
        onTap: (index) {
          // When tapped, jump to that page
          _onItemTapped(index);
        },
      ),
    );
  }
}
