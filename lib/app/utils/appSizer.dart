import 'package:flutter/material.dart';

class AppSizer {
  static late double screenHeight;
  static late double screenWidth;

  // Define font sizes from 8 to 50
  static late double fontSize8;
  static late double fontSize10;
  static late double fontSize12;
  static late double fontSize14;
  static late double fontSize16;
  static late double fontSize18;
  static late double fontSize20;
  static late double fontSize24;
  static late double fontSize28;
  static late double fontSize32;
  static late double fontSize36;
  static late double fontSize40;
  static late double fontSize44;
  static late double fontSize48;
  static late double fontSize50;

  static void init(BuildContext context) {
    screenHeight = MediaQuery.of(context).size.height;
    screenWidth = MediaQuery.of(context).size.width;

    fontSize8 = screenWidth * 0.02;   // Scaling factor for font size 8
    fontSize10 = screenWidth * 0.025; // Scaling factor for font size 10
    fontSize12 = screenWidth * 0.03;  // Scaling factor for font size 12
    fontSize14 = screenWidth * 0.035; // Scaling factor for font size 14
    fontSize16 = screenWidth * 0.04;  // Scaling factor for font size 16
    fontSize18 = screenWidth * 0.045; // Scaling factor for font size 18
    fontSize20 = screenWidth * 0.05;  // Scaling factor for font size 20
    fontSize24 = screenWidth * 0.06;  // Scaling factor for font size 24
    fontSize28 = screenWidth * 0.07;  // Scaling factor for font size 28
    fontSize32 = screenWidth * 0.08;  // Scaling factor for font size 32
    fontSize36 = screenWidth * 0.09;  // Scaling factor for font size 36
    fontSize40 = screenWidth * 0.1;   // Scaling factor for font size 40
    fontSize44 = screenWidth * 0.11;  // Scaling factor for font size 44
    fontSize48 = screenWidth * 0.12;  // Scaling factor for font size 48
    fontSize50 = screenWidth * 0.125; // Scaling factor for font size 50
  }
}
