import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../../data/Model/Profiles.dart';
import 'recentProfileController.dart';

class RecentProfileView extends GetView<RecentProfileController> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RecentProfileController());
    controller.fetchRecentViews();

    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: kPrimaryColor,
        title: const Text(
          'Recent Views',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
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

        if (controller.recentProfiles.isEmpty) {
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
            itemCount: controller.recentProfiles.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Display 2 columns
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (BuildContext context, int index) {
              final profile = controller.recentProfiles[index];
              return _buildRecentViewCard(profile, height, width);
            },
          ),
        );
      }),
    );
  }

  // Widget to build each recent view card with image, gradient overlay, and text
  Widget _buildRecentViewCard(Profile profile, double height, double width) {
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
                  profile.height,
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
