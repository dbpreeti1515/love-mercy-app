import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'about_app_screen.dart';

class ThankuScreen extends StatelessWidget {
  final String userId;
  final String userType;

  const ThankuScreen({super.key, required this.userId, required this.userType});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset("assets/lottie/splashback.png"),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: SvgPicture.asset("assets/lottie/thankutext.svg"),
              ),
              SizedBox(height: 15),
              Text(
                "May Allah bring you the one that is \nRIGHT for you.",
                style: GoogleFonts.playfairDisplay(
                    fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                textAlign: TextAlign.center,
              )
            ],
          ),
          Positioned(
            bottom: 50,
            left: 10,
            right: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Image.asset("assets/lottie/splash.png", scale: 10),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AboutAppScreen(
                            userId: userId,
                            userType: userType
                        ),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        "Click to continue",
                        style: GoogleFonts.nunitoSans(
                            fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 5),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.arrow_forward_ios_rounded,
                            color: Colors.black, size: 20),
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
}
