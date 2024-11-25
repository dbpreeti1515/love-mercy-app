import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

import '../../FamilyScreen/FamilyMeeting.dart';
import '../controllers/get_start_controller.dart';

class GetStartView extends StatefulWidget {
  const GetStartView({super.key});

  @override
  _GetStartViewState createState() => _GetStartViewState();
}

class _GetStartViewState extends State<GetStartView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  double _welcomeOpacity = 0;
  double _buttonOpacity = 0;

  @override
  void initState() {
    super.initState();

    // Animation controller for scaling the text and image
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000), // Faster scale animation duration (2 seconds)
    );

    // Animation starts at a very small scale and grows to full size
    _scaleAnimation = Tween<double>(begin: 0.00, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();

    // Show the welcome text after the image finishes its animation
    Future.delayed(const Duration(milliseconds: 3000), () {
      setState(() {
        _welcomeOpacity = 1;
      });
    });

    // Show the buttons after the welcome text appears
    Future.delayed(const Duration(milliseconds: 3000), () {
      setState(() {
        _buttonOpacity = 1;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white, // Optional: Background color
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              Appimages.background, // Replace with your background image path
              fit: BoxFit.cover, // Makes sure the image covers the entire screen
            ),
          ),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(), // Pushes content downward to match the positioning from the top

                // Scaling text and image with fast animation
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Column(
                    children: [
                      // Muslim Text Image
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30.0),
                        child: Image.asset(Appimages.MuslimText, width: w * 0.8),
                      ),
                      const SizedBox(height: 20),
                      // Muslim Couple Image
                      Image.asset(Appimages.MuslimCouple, height: h / 3),
                    ],
                  ),
                ),

                const SizedBox(height: 40), // Space between text and buttons

                // Fade-in welcome text after scaling animation
                AnimatedOpacity(
                  opacity: _welcomeOpacity,
                  duration: const Duration(seconds: 1), // Shorter fade duration
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'Welcome to In Love & Mercy',
                      style: AppTextstyle.primaryMid,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                const SizedBox(height: 40), // Space between text and buttons

                // Fade-in buttons after welcome text
                AnimatedOpacity(
                  opacity: _buttonOpacity,
                  duration: const Duration(seconds: 1), // Shorter fade duration for buttons
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // User button
                          ElevatedButton(
                            onPressed: () {
                              Get.toNamed('usersigninscreen',
                                  arguments: {'userType': 'User'});
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kbuttion, // Button color
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 40, vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: const Text(
                              'User',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          const SizedBox(width: 20), // Space between buttons
                          // Imam button   Get.to(FamilyMeeting());
                          ElevatedButton(
                            onPressed: () {
                              Get.toNamed('usersigninscreen',
                                  arguments: {'userType': 'Imam'});
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kbuttion, // Button color
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 40, vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: const Text(
                              'Imam',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18),
                            ),
                          ),
                        ],

                      ),
                      SizedBox(height: h/40,),
                      ElevatedButton(
                        onPressed: () {
                          Get.to(FamilyMeeting());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kbuttion, // Button color
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text(
                          'Family',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18),
                        ),
                      ),
                    ],
                  ),
                ),


                const Spacer(), // Pushes the content upwards for balance
              ],
            ),
          ),
        ],
      ),
    );
  }
}
