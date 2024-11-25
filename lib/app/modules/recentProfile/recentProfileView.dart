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
    // Fetch recent views when the screen is loaded
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //
    // });

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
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

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
          child: GridView.builder(
            itemCount: controller.recentProfiles.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Display 2 columns
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (BuildContext context, int index) {
              final profile = controller.recentProfiles[index];
              print([profile.name,profile.height,profile.countryOfResidence,profile.gender]);
              return _buildRecentViewCard(profile);
            },
          ),
        );
      }),
    );
  }

  // Widget to build each recent view card with image, gradient overlay, and text
  Widget _buildRecentViewCard(Profile profile) {
    String profileImage = profile.gender.toLowerCase() == 'male'
        ? Appimages.maleBadge // Use male badge image path
        : Appimages.FemaleBadge; // Use female badge image path

    return InkWell(
      onTap: () {
        Get.toNamed("/user-profile-detail-screen",arguments: profile.userID);
      },
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              profileImage,
              height: double.infinity,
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
