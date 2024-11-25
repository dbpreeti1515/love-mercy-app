import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'AppColour.dart';
import 'appSizer.dart';


class AppTextstyle {
  // Using GoogleFonts with AppSizer for dynamic font sizing
  static final TextStyle primary = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 28, // Use dynamic font size
      color: kPrimaryColor,
    ),
  );

  static final TextStyle primaryMid = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 24, // Use dynamic font size
      color: kPrimaryColor,
    ),
  );
  static final TextStyle WhiteMid24 = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 24, // Use dynamic font size
      color: Colors.white,
    ),
  );
  static final TextStyle primaryMidlarge = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 32, // Use dynamic font size
      color: kPrimaryColor,
    ),
  );

  static final TextStyle primaryMidsmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 20, // Use dynamic font size
      color: kPrimaryColor,
    ),
  );

  static final TextStyle whitesmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 16,
      color: kwhiteColor,
    ),
  );
  static final TextStyle primarysmall16 = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 16,
      color: kPrimaryColor,
    ),
  );

  static final TextStyle whitesmallnormal = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 16,
      color: kwhiteColor,
    ),
  );
  static final TextStyle whitesmallmid = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 20,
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
  static final TextStyle whitemidlarge = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w800,
      fontSize:19,
      color: kwhiteColor,
    ),
  );
  static final TextStyle whitelarge = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w800,
      fontSize:24,
      color: kwhiteColor,
    ),
  );
  static final TextStyle whiteverysmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 12,
      color: kwhiteColor,
    ),
  );

  static final TextStyle greysmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 16,
      color: Colors.black45,
    ),
  );

  static final TextStyle primarysmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 18,
      color: kPrimaryColor,
    ),
  );
  static final TextStyle primarysmall10 = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 10,
      color: kPrimaryColor,
    ),
  );
  static final TextStyle greyysmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 18,
      color: kgreyDarkColour,
    ),
  );

  static final TextStyle blacksmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 16,
      color: kblackColor,
    ),);
  static final TextStyle blacksmallnormal = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 12,
      color: kblackColor,
    ),);
  static final TextStyle greysmall15 = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 15,
      color: Colors.grey,
    ),);
  static final TextStyle blackmid = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w800,
      fontSize: 18,
      color: kblackColor,
    ),);
  static final TextStyle blacksmall12 = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w800,
      fontSize: 12,
      color: kblackColor,
    ),);
  static final TextStyle blackmid17 = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w800,
      fontSize: 17,
      color: kblackColor,
    ),);
  static final TextStyle blackmidlight = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 18,
      color: Colors.black,
    ),);

  static final TextStyle black17normal = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 17,
      color: Colors.black,
    ),);

  static final TextStyle blackmidd = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 18,
      color: Colors.black,
    ),);
  static final TextStyle blacklightt16 = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 16,
      color: Colors.black,
    ),);
  static final TextStyle greensmall = GoogleFonts.roboto(
    textStyle: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16, // Use dynamic font size
        color: kgreeenColor
    ),
  );

  static final TextStyle blacklarge = GoogleFonts.roboto(
    textStyle: TextStyle(
      // fontWeight: FontWeight.w800,
      fontSize: 22,
      color: kblackColor,
    ),);

  static final TextStyle blacklarge30 = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w800,
      fontSize: 30,
      color: kblackColor,
    ),);

  static final TextStyle purplelightmid = GoogleFonts.roboto(
    textStyle: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  color: Colors.purple, // Add your color
  decoration: TextDecoration.underline,
  ),);
  static final TextStyle purpleligh = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: Colors.purple, // Add your color
      // decoration: TextDecoration.underline,
    ),);


  static final TextStyle blacklight = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 18,
      color: kblackColor,
    ),);

  static final TextStyle blackverysmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 12,
      color: kblackColor,
    ),);
  static final TextStyle blackverysmallbold = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w800,
      fontSize: 12,
      color: kblackColor,
    ),);
  static final TextStyle greysmall20 = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 18,
      color: Colors.grey
    ),);
  static final TextStyle greybold20 = GoogleFonts.roboto(
    textStyle: TextStyle(
        fontWeight: FontWeight.w800,
        fontSize: 20,
        color: Colors.grey
    ),);

  static final TextStyle greysmall10 = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 12,
      color: Colors.grey
    ),);

  static final TextStyle Whiteverysmall = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 13,
      color: kwhiteColor,
    ),);
  static final TextStyle orangelight = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 16,
      color: Colors.orange,
    ),);
  static final TextStyle blacksmallunderline = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: Colors.black, // Add your color
      decoration: TextDecoration.underline,
    ),);
  static final TextStyle greysmallunderline = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: Colors.grey, // Add your color
      decoration: TextDecoration.underline,
    ),);
  static final TextStyle blacklight18 = GoogleFonts.roboto(
    textStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 18,
      color: Colors.black,
    ),);

}
