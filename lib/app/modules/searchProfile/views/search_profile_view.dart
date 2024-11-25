import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swipe_cards/swipe_cards.dart';
import '../../../../match_preference_screen.dart';
import '../../../data/Model/Profiles.dart';
import '../../../utils/AppColour.dart'; // Replace this with your actual color file
import '../../../utils/appStyle.dart'; // Replace this with your actual style file
import '../controllers/search_profile_controller.dart';

class SearchProfileView extends GetView<SearchProfileController> {
  const SearchProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        title: Container(
          height: height / 20,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: TextFormField(
            readOnly: true,
            onChanged: (value) => controller.onSearch(value),
            decoration: InputDecoration(
              border: InputBorder.none,
              prefixIcon: const Icon(
                Icons.search,
                color: Colors.white,
              ),
              hintText: "Search...",
              hintStyle: AppTextstyle.whitesmallmid,
            ),
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Swipe Cards with MatchEngine
          Expanded(
            child: SwipeCards(
              matchEngine: controller.matchEngine,
              itemBuilder: (BuildContext context, int index) {
                // Build your profile card using SwipeItem content
                return _buildProfileCard(height, width, controller.profiles[index]);
              },
              onStackFinished: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("You've reached the end of the stack.")),
                );
              },
              itemChanged: (SwipeItem item, int index) {
                controller.updateCurrentIndex(index); // Update the current profile index
              },
              upSwipeAllowed: false, // Disable up swipe
              fillSpace: true,
            ),
          ),
          const SizedBox(height: 10),

          // Pass and Interested Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Pass Button
              Column(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.all(15),
                      shadowColor: Colors.transparent,
                    ),
                    onPressed: () {
                      controller.matchEngine.currentItem?.nope();
                    },
                    child: const Icon(
                      Icons.close,
                      color: Colors.red,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Pass',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(width: 40),
              // Interested Button
              Column(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.all(15),
                      shadowColor: Colors.transparent,
                    ),
                    onPressed: () {
                      controller.matchEngine.currentItem?.like();
                    },
                    child: const Icon(
                      Icons.favorite,
                      color: Colors.purple,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Interested',
                    style: TextStyle(color: Colors.purple, fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Profile Card Widget
  Widget _buildProfileCard(double height, double width, Profile profile) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 5,
      child: Stack(
        children: [
          // Profile Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              profile.image, // Dynamic profile image
              height: height / 1.8,
              width: double.infinity,
              fit: BoxFit.cover, // Ensures the image fits the container
            ),
          ),
          // Black gradient overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [
                    kPrimaryColor.withOpacity(0.008), // Transparent at the top
                    kPrimaryColor.withOpacity(0.08), // Lighter near the middle
                    kPrimaryColor.withOpacity(0.5), // Darker at the bottom
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.6, 1.0],
                ),
              ),
            ),
          ),
          // Match details positioned at the bottom
          Positioned(
            bottom: 10,
            left: 10,
            right: 10,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and age
                  Text(
                    '${profile.name}, ${profile.age} yrs',
                    style: AppTextstyle.whitemidlarge, // Custom text style
                  ),
                  const SizedBox(height: 5),
                  // Profile details
                  Text(
                    profile.details, // Dynamic profile details
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
