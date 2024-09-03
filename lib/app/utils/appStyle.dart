import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'AppColour.dart';
import 'appSizer.dart';


class AppTextstyle {
  // Using GoogleFonts with AppSizer for dynamic font sizing
  static final TextStyle primary = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: AppSizer.fontSize28, // Use dynamic font size
      color: kPrimaryColor,
    ),
  );

  static final TextStyle primaryMid = GoogleFonts.lato(
    textStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: AppSizer.fontSize24, // Use dynamic font size
      color: kPrimaryColor,
    ),
  );

  static final TextStyle whitesmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: AppSizer.fontSize16,
      color: kwhiteColor,
    ),
  );
  static final TextStyle whitesmallmid = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: AppSizer.fontSize20,
      color: kwhiteColor,
    ),
  );
  static final TextStyle whitemid = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w800,
      fontSize:16,
      color: kwhiteColor,
    ),
  );
  static final TextStyle whiteverysmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: AppSizer.fontSize12,
      color: kwhiteColor,
    ),
  );

  static final TextStyle greysmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: AppSizer.fontSize16,
      color: Colors.black45,
    ),
  );

  static final TextStyle primarysmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: AppSizer.fontSize18,
      color: kPrimaryColor,
    ),
  );
  static final TextStyle greyysmall = GoogleFonts.lato(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: AppSizer.fontSize18,
      color: kgreyDarkColour,
    ),
  );

  static final TextStyle blacksmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: AppSizer.fontSize16,
      color: kblackColor,
    ),);
  static final TextStyle blackmid = GoogleFonts.lato(
    textStyle: TextStyle(
      fontWeight: FontWeight.w800,
      fontSize: AppSizer.fontSize18,
      color: kblackColor,
    ),);
  static final TextStyle greensmall = GoogleFonts.lato(
    textStyle: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: AppSizer.fontSize16, // Use dynamic font size
        color: kgreeenColor
    ),
  );
}
