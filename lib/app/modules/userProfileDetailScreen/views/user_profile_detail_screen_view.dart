import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../../requestCallUser/requestUserCallView.dart';
import '../controllers/user_profile_detail_screen_controller.dart';

class UserProfileDetailScreenView extends GetView<UserProfileDetailScreenController> {
  const UserProfileDetailScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title:  Text('Fatima Rahman',style: AppTextstyle.whitemidlarge,),
        // centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios,color: Colors.white,),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(width, height,context),
            const SizedBox(height: 20),
            _buildSectionTitle('About Bio'),
            Text(
              'Living life one pose at a time. As a model, I’ve learned to embrace beauty in all its forms. When I’m not on the runway, I’m exploring new places and creating art with my own unique style.',
              style: AppTextstyle.blacksmallnormal,
            ),
            const SizedBox(height: 20),
            _buildSectionTitle('Basic Details'),
            _buildDetailRow(Appimages.femaleicon, 'Woman'),
            _buildDetailRow(Appimages.calendericon, '29 yrs'),
            _buildDetailRow(Appimages.single, 'Single'),
            _buildDetailRow(Appimages.children, 'No children'),
            _buildDetailRow(Appimages.eyes, 'Brown'),
            const SizedBox(height: 20),
            _buildSectionTitle('Location'),
            _buildDetailRow(Appimages.residence, 'Country of Residence: Pakistan'),
            const SizedBox(height: 20),
            _buildSectionTitle('Education & Occupation'),
            _buildDetailRow(Appimages.bachlor, 'Bachelor\'s Degree'),
            _buildDetailRow(Appimages.freelance, 'Freelancer'),
            const SizedBox(height: 20),
            Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Lifestyle'),
                  Wrap(
                    spacing: 10,  // Space between chips horizontally
                    runSpacing: 10,  // Space between chips vertically
                    children: [
                      _buildChips(height, "assets/images/smoker.png", "Non-Smoker"),
                      _buildChips(height, "assets/images/photography.png", "Photography"),
                      _buildChips(height, "assets/images/yogs.png", "Yoga"),
                      _buildChips(height, "assets/images/skincare.png", "Skin Care"),
                      _buildChips(height, "assets/images/cooking.png", "Cooking"),
                      _buildChips(height, "assets/images/longDrive.png", "Long Drive"),
                    ],
                  ),
                ],
              ),
            ),


            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2), // Shadow color
                            spreadRadius: 2, // Spread the shadow
                            blurRadius: 5, // Blur the shadow for smoothness
                            offset: const Offset(0, 3), // Position of shadow
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: height / 25,
                        backgroundColor: kwhiteColor, // Background color of the CircleAvatar
                        child: SvgPicture.asset(
                          "assets/images/cross.svg",
                          height: height / 25, // Adjust height of the SVG to fit inside the CircleAvatar
                          width: height / 25, // Adjust width of the SVG to fit inside the CircleAvatar
                        ),
                      ),
                    ),
                    const SizedBox(height: 5), // Adjusted spacing between icon and text
                    AppTextNunito(
                      text: "Pass",
                      style: const TextStyle(
                        color: Colors.red,
                        height: 1.2, // Adjust this value to control the distance between text lines
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2), // Shadow color
                            spreadRadius: 2, // Spread the shadow
                            blurRadius: 5, // Blur the shadow for smoothness
                            offset: const Offset(0, 3), // Position of shadow
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: height / 25,
                        backgroundColor: kwhiteColor, // Background color of the CircleAvatar
                        child: Image.asset(
                          "assets/images/heart.png",
                          height: height / 25, // Adjust height of the SVG to fit inside the CircleAvatar
                          width: height / 25, // Adjust width of the SVG to fit inside the CircleAvatar
                        ),
                      ),
                    ),
                    const SizedBox(height: 5), // Adjusted spacing between icon and text
                    AppTextNunito(
                      text: "Interested",
                      style: const TextStyle(
                        color: kPrimaryColor,
                        height: 1.2, // Adjust this value to control the distance between text lines
                      ),
                    ),
                  ],
                ),
              ],
            )


            // _buildActionButtons(width, height),
          ],
        ),
      ),
    );
  }

  // Widget for profile header with image and basic info
  Widget _buildProfileHeader(double width, double height,context) {
    // var height = MediaQuery.of(context).size.height;
    // var width = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        // Profile image
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            Appimages.FemaleBadge, // Replace with your actual image path
            height: height/1.8 ,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        // Black gradient overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [
                  kPrimaryColor.withOpacity(0.008), // Semi-transparent black at the top
                  kPrimaryColor.withOpacity(0.08), // Lighter black near the bottom
                  kPrimaryColor.withOpacity(0.5), // Fully transparent at the very bottom
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.6, 1.0], // Adjust stops to control gradient strength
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
            child: Column(mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    'Fatima Rahman, 24 yrs',
                    style: AppTextstyle.whitemidlarge

                ),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const Text(
                          '5\'2",Sayed',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          'Islamabad, Islamabad Capital',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          'Territory\nPakistan',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(onTap: (){
                      // Navigator.push(context, MaterialPageRoute(builder: (context) => RequestUserCallView()));
                    },

                      child: CircleAvatar(
                        radius: height/30,
                        backgroundColor: Colors.white,
                        child:SvgPicture.asset(Appimages.calender),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }


  // Section title widget
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style:AppTextstyle.primaryMid
      ),
    );
  }

  // Detail row widget (Icon + text)
  Widget _buildDetailRow(String svgAssetPath, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          // Container for shadow and CircleAvatar
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2), // Shadow color
                  spreadRadius: 2, // Spread the shadow
                  blurRadius: 5, // Blur the shadow for smoothness
                  offset: const Offset(0, 3), // Position of shadow
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.white,
              child: SvgPicture.asset(
                svgAssetPath, // Path to your SVG asset
                height: 20, // Set the height for the SVG icon
                width: 20, // Set the width for the SVG icon
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }


  // Chips for lifestyle section
  Widget _buildChips(double height, String assetImagePath, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), // Padding for the container
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orange, width: 1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // Let the width adjust based on content
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            assetImagePath, // Path to the asset image
            height: 20,
            width: 20,
          ),
          const SizedBox(width: 5), // Space between icon and text
          AppTextNunito(text:
            text,
            style: AppTextstyle.orangelight
          ),
        ],
      ),
    );
  }

  // Widget for action buttons (Pass, Interested)
  // Widget _buildActionButtons(double width, double height) {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceAround,
  //     children: [
  //       ElevatedButton.icon(
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: Colors.redAccent,
  //           padding: EdgeInsets.symmetric(horizontal: width * 0.2, vertical: height * 0.015),
  //         ),
  //         onPressed: () {
  //           // Pass logic
  //         },
  //         icon: const Icon(Icons.close, color: Colors.white),
  //         label: const Text('Pass', style: TextStyle(color: Colors.white)),
  //       ),
  //       ElevatedButton.icon(
  //         style: ElevatedButton.styleFrom(
  //           backgroundColor: Colors.purple,
  //           padding: EdgeInsets.symmetric(horizontal: width * 0.2, vertical: height * 0.015),
  //         ),
  //         onPressed: () {
  //           // Interested logic
  //         },
  //         icon: const Icon(Icons.favorite, color: Colors.white),
  //         label: const Text('Interested', style: TextStyle(color: Colors.white)),
  //       ),
  //     ],
  //   );
  // }
}
