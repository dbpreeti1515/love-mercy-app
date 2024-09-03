import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/appImages.dart'; // Update this import path as per your project structure

import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: h/2,
            width: w/1,
            // color: Colors.red,
            child:SvgPicture.asset(
              Appimages.meshgradient,
            ) ,
          ),
        ],
      ),
    );
  }
}
