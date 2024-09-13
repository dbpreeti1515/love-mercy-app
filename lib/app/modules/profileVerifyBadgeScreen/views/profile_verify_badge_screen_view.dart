import 'dart:io'; // For using the File type
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import '../../../utils/appStyle.dart';
import '../controllers/profile_verify_badge_screen_controller.dart';

class ProfileVerifyBadgeScreenView
    extends GetView<ProfileVerifyBadgeScreenController> {
  final String avatarImagePath =
      '/mnt/data/12.09.2024_17.46.20_REC.png'; // Add the correct image path

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   backgroundColor: Colors.purple,
      //   title: const Text('Verified Badge'),
      //   centerTitle: true,
      // ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: w * 0.08, vertical: h * 0.03),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Top badge image
                  SizedBox(height: h * 0.05),

                  Image.asset(
                    Appimages
                        .meshgradient, // Use any badge image here or from assets
                    height: h * 0.2,
                  ),

                  SizedBox(height: h * 0.03),

                  // Success Message
                   AppTextNunito(text:
                    "Congratulations! You’ve Earned a Verified Badge",
                    textAlign: TextAlign.center,
                    style: AppTextstyle.purpleligh
                  ),

                  SizedBox(height: h * 0.02),

                  AppTextNunito(text:
                    "You did it! Your government ID and selfie have been successfully verified.",
                    textAlign: TextAlign.center,
                    style: AppTextstyle.orangelight,
                  ),

                  SizedBox(height: h * 0.02),

                   Row(mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       AppTextNunito(text:
                        "You’re now part of our trusted community.",
                        textAlign: TextAlign.center,
                        style:AppTextstyle.blackverysmallbold,
                                         ),
                       Image(image: AssetImage(Appimages.groupp),height: h/20,),
                     ],
                   ),

                  SizedBox(height: h * 0.05),

                  // Show the avatar after 2 seconds delay
                  Obx(() {
                    return controller.isAvatarVisible.value
                        ? Stack(
                      alignment: Alignment.center, // Aligning checkmark with image
                      children: [
                        Image.asset(
                          Appimages.maleBadge, // Show the avatar image from the file
                          fit: BoxFit.cover,
                          width: w * 0.5,
                          height: h * 0.3,
                        ),
                        // Only show the checkmark when the image is visible
                        Positioned(
                          bottom: h / 4,
                          right: w / 20,
                          child: SvgPicture.asset(Appimages.checkmark),
                        ),
                      ],
                    )
                        : SizedBox();
                  }),
                  SizedBox(height: h/90),
                  AppTextNunito(text: "Welcome !",style: AppTextstyle.primaryMid,),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
