import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../controllers/my_matches_screen_controller.dart';

class MyMatchesScreenView extends StatelessWidget {
  final String viewType; // Pass this to differentiate between "Recent Views" or "New Matches"

  const MyMatchesScreenView({Key? key, required this.viewType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Initialize the controller using Get.put
    final controller = Get.put(MyMatchesScreenController());

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Dynamically update the app bar title based on the view type
    String appBarTitle = viewType == 'recent' ? 'Recent Views' : 'My Matches';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: Text(
          appBarTitle,
          style: const TextStyle(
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
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
        child: GridView.builder(
          itemCount: controller.matches.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Display 2 columns
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (BuildContext context, int index) {
            final match = controller.matches[index];
            return _buildMatchCard(match);
          },
        ),
      ),
    );
  }

  // Widget to build each match card with image, gradient overlay, and text
  Widget _buildMatchCard(Match match) {
    return InkWell(onTap: (){
      Get.toNamed("/user-profile-detail-screen");
    },
      child: Stack(
        children: [
          // Match image with rounded corners
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              Appimages.FemaleBadge, // Replace with your actual image path
              height: double.infinity, // Make the image fill the card
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // Gradient overlay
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
          // Match details text positioned at the bottom
          Positioned(
            bottom: 10,
            left: 10,
            right: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${match.name}, ${match.age} yrs',
                  style: AppTextstyle.whiteverysmall,
                ),
                const SizedBox(height: 5),
                Text(
                  '${match.height}, ${match.city}, ${match.state}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  match.country,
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
