import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/AppImages.dart';

class AboutAppScreen extends StatelessWidget {
  final String userId;
  final String userType;

  const AboutAppScreen({super.key, required this.userId, required this.userType});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset("assets/lottie/splashback.png"),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 50),
                  Center(
                    child: Text(
                      "6 Steps for using",
                      style: GoogleFonts.playfairDisplay(fontSize: 37, fontWeight: FontWeight.w600),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "In Love",
                        style: GoogleFonts.playfairDisplay(fontSize: 37, fontWeight: FontWeight.w600),
                        textAlign: TextAlign.center,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Image.asset("assets/lottie/splash.png", scale: 10),
                      ),
                      Text(
                        "Mercy",
                        style: GoogleFonts.playfairDisplay(fontSize: 37, fontWeight: FontWeight.w600),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  SizedBox(height: 50),

                  _buildStepItem("assets/lottie/docEdit.svg", "Make your profile and verify your identity."),
                  _buildStepItem(
                      Appimages.calender,
                      "Female users set up an availability schedule via our app calendar system located on the homepage."),
                  _buildStepItem("assets/images/search.svg", "Search and like profiles that match your listed criteria."),
                  _buildStepItem(
                    "assets/images/activemeetingd.svg",
                    "Once both parties are interested and matched, users can request a video call based on female availability listed.",
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                    child: Center(
                      child: Text(
                        "*Wali/Guardians and/or family members can be included on each call by sharing Meeting ID*",
                        style: GoogleFonts.nunitoSans(fontSize: 15, color: Colors.black, fontStyle: FontStyle.italic),
                      ),
                    ),
                  ),
                  _buildStepItem(
                    "assets/lottie/Layer_1.svg",
                    "Done with the call? Use the automated messages to let the person know if you want to continue talking or not with just one click after each call.",
                  ),
                  _buildStepItem("assets/lottie/imamHome.svg",
                      "Imam Premarital and Wali Consultations are available for your use."),

                  SizedBox(height: 10),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 10,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.offAllNamed(
                      '/profile-creation-screen',
                      arguments: {'userId': userId, 'userType': userType},
                    );
                    // You can navigate to another screen and pass `userId` and `userType` again if needed
                  },
                  child: Row(
                    children: [
                      Text(
                        "Click to continue",
                        style: GoogleFonts.nunitoSans(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 5),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.arrow_forward_ios_rounded, color: Colors.black, size: 20),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepItem(String iconPath, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(iconPath, height: 45), // Custom icons
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.nunitoSans(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
