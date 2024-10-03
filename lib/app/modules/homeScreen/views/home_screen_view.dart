import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/match_preference_screen.dart';

import '../../../../appDrawer.dart';
import '../../../../notificationScreen.dart';
import '../../../utils/appColour.dart';
import '../../myMatchesScreen/views/my_matches_screen_view.dart';
import '../../partner/PartnerPrefrence.dart';
import '../controllers/home_screen_controller.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;

    return Scaffold(
      drawer:CustomDrawer(),
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        // backgroundColor: kPrimaryColor,
        title:  AppTextNunito(text:
          'Omar Hassan',
          style: AppTextstyle.whitemidlarge,
        ),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                // Open the drawer when the icon is tapped
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {
              Get.to(NotificationScreen());
            },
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
                            style: AppTextstyle.blacklightt16,
                          ),
                          AppTextNunito(text:
                          'Get access to better matches',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                      SizedBox(width: w/10,),

                      GestureDetector(onTap: (){
                        Get.toNamed('/my-subcription-screen');
                      },
                        child: Container(width: w/2.8,alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(horizontal: w/40,vertical: h/70),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: kbuttionColour,
                          ),
                          child: Row(mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppTextNunito(text:
                                'Upgrade Now ',
                                style: AppTextstyle.whitemid,
                              ),
                              Icon(Icons.arrow_forward_ios,color: Colors.white,size: h/60,)
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: h/20),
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
                  Container(width: w/1.8,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         AppTextNunito(text:
                          'Customize Your Matches',
                         style: AppTextstyle.blacklightt16,),

                         // SizedBox(height: h/100),
                        AppTextNunito(text:
                          'Set preferences to get better match suggestions.', style:  TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        const SizedBox(height: 8),

                      ],
                    ),
                  ),
                  SizedBox(width: w/30,),
                  GestureDetector(onTap: (){
                    // Get.to(MatchPreferencesScreen());
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>PartnerprefrenceView(),
                      ),
                    );
                  },
                    child: Container(width: w/3.5,
                      padding: EdgeInsets.symmetric(horizontal: w/40,vertical: h/70),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: kbuttionColour,
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppTextNunito(text:
                          'Customize',
                            style: AppTextstyle.whitemid,
                          ),
                          Icon(Icons.arrow_forward_ios,color: Colors.white,size: h/60,)
                        ],
                      ),
                    ),
                  ),
                ],
              ),
               SizedBox(height: h/50),

              // New Matches Section


              // New Matches List
              // New Matches Section
              sectionHeading('New Matches', 'Discover potential matches', () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MyMatchesScreenView(viewType: 'new_matches'), // For new matches
                  ),
                );
              }),
              const SizedBox(height: 8),
              horizontalList(h, w),

              const SizedBox(height: 16),

              // Recent Views Section
              sectionHeading('Recent Views', 'See who viewed your profile', () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MyMatchesScreenView(viewType: 'recent'), // For recent views
                  ),
                );
              }),
              const SizedBox(height: 8),
              horizontalList(h, w),
            ],
          ),
        ),
      ),
    );
  }

  // Helper function to create horizontal lists like New Matches and Recent Views
  Widget horizontalList(double h, double w) {
    return SizedBox(height: h/2.5,
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: 4, // Adjust based on the number of matches
        itemBuilder: (context, index) {
          return Container(  decoration: BoxDecoration(
              border: Border.all(color: Colors.black12)
          ),
            width: w * 0.38,
            margin: const EdgeInsets.only(right: 16),
            child: GestureDetector(onTap: (){
              Get.toNamed("/user-profile-detail-screen");
            },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Match Image
                  Stack(
                    children: [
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
                      Positioned(top: h/6,
                          child: Container(padding: EdgeInsets.only(left: h/90),
                            alignment: Alignment.centerLeft,
                        height: h/30,width: w* 0.4,
                        color: Colors.black12,
                            child: AppTextNunito(text: "Aisha Malick",style: AppTextstyle.whitesmall,),
                      ))
                    ],
                  ),

                  SizedBox(height: h/90),
                   Container(height: h/10,
                     padding: EdgeInsets.only(left: h/90),

                     child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         AppTextNunito(text:
                          '29 yrs, 5\'7", Sheikh',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                                         ),
                         AppTextNunito(text:
                         'Peshawar, khyber,',
                           style: TextStyle(fontSize: 12, color: Colors.grey),
                         ),
                         AppTextNunito(text:
                         'Pakhtunkhwa,',
                           style: TextStyle(fontSize: 12, color: Colors.grey),
                         ),
                         AppTextNunito(text:
                         'Pakistan',
                           style: TextStyle(fontSize: 12, color: Colors.grey),
                         ),
                       ],
                     ),
                   ),
                  // SizedBox(height: h/90),
                  Padding(
                    padding:  EdgeInsets.all( h/90),
                    child: Container(alignment: Alignment.center,
                      height: h/20,
                      width: w/2.8,
                      decoration: BoxDecoration(
                      border: Border.all(color: Colors.orange,width: 2,),
                      borderRadius: BorderRadius.circular(8)
                    ),
                      child:  AppTextNunito(text:
                        'Connect Now',
                        style: AppTextstyle.blackmidlight,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
