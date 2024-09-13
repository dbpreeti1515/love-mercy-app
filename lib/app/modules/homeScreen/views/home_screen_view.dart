import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

import '../controllers/home_screen_controller.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;

    return Scaffold(

      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title:  AppTextNunito(text:
          'Omar Hassan',
          style: AppTextstyle.whitemid,
        ),
        centerTitle: false,
        leading: Icon(Icons.menu,color: Colors.white,),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none,color: Colors.white,),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(h/40),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Section with Avatar and Progress Bar
              AppTextRoboto(text: "Profile",style: AppTextstyle.blackmidlight,),
              SizedBox(height: h/90,),
              Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage(Appimages.useravtar), // Replace with your image asset
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Your profile is 75% completed',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: 0.75, // 75% progress
                          backgroundColor: Colors.grey[300],
                          color: Colors.purple,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Complete your profile to get better matches.',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: h/90,),
              AppTextRoboto(text: "Edit Profile",style: AppTextstyle.purplelightmid,),
              // Upgrade to Premium Section
              SizedBox(height: h/30,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          AppTextNunito(text:
                            'Upgrade to Premium',
                            textAlign: TextAlign.start,
                            style: AppTextstyle.blackmidd,
                          ),
                          AppTextNunito(text:
                          'Get access to better matches',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                      SizedBox(width: w/10,),

                      GestureDetector(onTap: (){},
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: w/40,vertical: h/70),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.orange,
                          ),
                          child: Row(
                            children: [
                              AppTextNunito(text:
                                'Upgrade Now ',
                                style: TextStyle(fontSize: 13, color: Colors.white),
                              ),
                              Icon(Icons.arrow_forward_ios,color: Colors.white,size: h/60,)
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: h/20),
                  // ElevatedButton(
                  //   onPressed: () {},
                  //   style: ElevatedButton.styleFrom(
                  //     backgroundColor: Colors.orange,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(8),
                  //     ),
                  //   ),
                  //   child: const Text(
                  //     'Upgrade Now',
                  //     style: TextStyle(fontSize: 16, color: Colors.white),
                  //   ),
                  // ),

                  Container(height: h/11,width: w/1.1,padding: EdgeInsets.all(h/80),
                    decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTextNunito(text:
                          'Premium Membership',
                          style: AppTextstyle.blackverysmall),
                        AppTextNunito(text:
                        'Unlock advanced features',
                            style: AppTextstyle.blackmidlight),
                      ],
                    ),
                  ),


                ],
              ),
              SizedBox(height: h/50),

         //
              // Customize Your Matches Section
              Row(
                children: [
                  Container(width: w/1.5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Customize Your Matches',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Set preferences to get better match suggestions.',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        const SizedBox(height: 8),

                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Customize',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // New Matches Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'New Matches',
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'View All',
                    style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                        fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // New Matches List
              // New Matches Section
              sectionHeading('New Matches', 'Discover potential matches', () {}),
              const SizedBox(height: 8),
              horizontalList(h, w),

              const SizedBox(height: 16),

              // Recent Views Section
              sectionHeading('Recent Views', 'See who viewed your profile', () {}),
              const SizedBox(height: 8),
              horizontalList(h, w),
            ],
          ),
        ),
      ),
    );
  }
  // Helper function to create section headings with "View All"
  Widget sectionHeading(String title, String subtitle, VoidCallback onViewAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
        TextButton(
          onPressed: onViewAll,
          child: const Text(
            'View All',
            style: TextStyle(
                color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ),
      ],
    );
  }

  // Helper function to create horizontal lists like New Matches and Recent Views
  Widget horizontalList(double h, double w) {
    return SizedBox(
      height: h/2.4,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3, // Adjust based on the number of matches
        itemBuilder: (context, index) {
          return Container(
            width: w * 0.4,
            margin: const EdgeInsets.only(right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Match Image
                Container(
                  height: h * 0.2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image:  DecorationImage(
                      image: AssetImage(Appimages.FemaleBadge), // Replace with actual image asset
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Aisha Malik',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  '29 yrs, 5\'7", Sheikh\nPeshawar, Khyber Pakhtunkhwa\nPakistan',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Colors.orange),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Connect Now',
                    style: TextStyle(color: Colors.orange),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
