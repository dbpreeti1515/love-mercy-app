
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:inloveandmercy/app/modules/homeScreen/controllers/home_screen_controller.dart';
import 'package:inloveandmercy/app/modules/likesProfile/likesController.dart';

import '../../data/Model/Profiles.dart';
import '../../utils/AppColour.dart';
import '../../utils/AppImages.dart';
import '../../utils/appStyle.dart';
import '../myMatchesScreen/controllers/my_matches_screen_controller.dart';

class MyLikesScreenView extends StatelessWidget {
  const MyLikesScreenView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MyLikesScreenController());
    final homeController = HomeScreenController();

    // controller.fetchMatches();

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: const Text(
          'My Likes',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.likes.isEmpty) {
          return Center(
            child: Text(
              "No data present",
              style: AppTextstyle.primaryMid,
            ),
          );
        }

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
          child: GridView.builder(
            itemCount: controller.likes.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Display 2 columns
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (BuildContext context, int index) {
              final profile = controller.likes[index];
              return _buildProfileCard(profile, height, width);
            },
          ),
        );
      }),
    );
  }

  // Widget to build each profile card with image, gradient overlay, and text
  Widget _buildProfileCard(Profile profile, double height, double width) {
    String profileImage = (profile.image != null && profile.image.isNotEmpty)
        ? profile.image // Use network image if available
        : (profile.gender.toLowerCase() == 'male'
        ? Appimages.maleBadge // Default male avatar
        : Appimages.FemaleBadge); // Default female avatar

    return InkWell(
      onTap: () {
        Get.toNamed("/user-profile-detail-screen", arguments: profile.userID);
      },
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: profileImage.startsWith('http') || profileImage.startsWith('https')
                ? Image.network(
              profileImage,
              height: height / 3.5, // Adjusted height for grid items
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) => Image.asset(
                profile.gender.toLowerCase() == 'male' ? Appimages.maleBadge : Appimages.FemaleBadge,
                height: height / 3.5,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            )
                : Image.asset(
              profileImage,
              height: height / 3.5,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 10,
            right: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${profile.name}, ${profile.age} yrs',
                  style: AppTextstyle.whiteverysmall,
                ),
                const SizedBox(height: 5),
                Text(
                  profile.details,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  profile.countryOfResidence,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}