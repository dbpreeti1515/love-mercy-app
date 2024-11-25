import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/recentProfile/recentProfileView.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/match_preference_screen.dart';

import '../../../../appDrawer.dart';
import '../../../../notificationScreen.dart';
import '../../../data/Model/Profiles.dart';
import '../../../utils/appColour.dart';
import '../../FamilyScreen/FamilyMeeting.dart';
import '../../editFemaleSlot/editFemaleSlotView.dart';
import '../../femaleVideoCall/joincall.dart';
import '../../myMatchesScreen/views/my_matches_screen_view.dart';
import '../../partner/PartnerPrefrence.dart';
import '../../profileCreationScreen/views/profile_creation_screen_view.dart';
import '../controllers/home_screen_controller.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;
    Get.put(HomeScreenController());
    controller.reloadData();
    return Scaffold(
      drawer: CustomDrawer(),
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: Obx(() => AppTextNunito(
          text: controller.userName.value,
          style: AppTextstyle.whitemidlarge,
        )),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu, color: Colors.white),
              onPressed: () {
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
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Padding(
          padding: EdgeInsets.all(h / 40),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Section with Avatar and Progress Bar
                AppTextRoboto(text: "Profile", style: AppTextstyle.blackmidlight),
                SizedBox(height: h / 90),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage( controller.currentUserGender.toLowerCase() == 'male'
                          ? Appimages.maleBadge // Male badge image
                          : Appimages.FemaleBadge),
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
                SizedBox(height: h / 90),
                InkWell(
                  onTap: () {
                    Get.to(ProfileCreationScreenView());
                  },
                  child: AppTextRoboto(
                    text: "Edit Profile",
                    style: AppTextstyle.purplelightmid,
                  ),
                ),
                // Upgrade to Premium Section
                SizedBox(height: h / 30),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTextNunito(
                              text: 'Upgrade to Premium',
                              textAlign: TextAlign.start,
                              style: AppTextstyle.blacklightt16,
                            ),
                            AppTextNunito(
                              text: 'Get access to better matches',
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                          ],
                        ),
                        SizedBox(width: w / 20),
                        GestureDetector(
                          onTap: () {
                            Get.toNamed('/my-subcription-screen');
                            // Get.to(JoinConferencePage(userid : controller.currentUserID,username :controller.userName.value));
                          },
                          child: Container(
                            width: w / 2.6,
                            alignment: Alignment.center,
                            padding: EdgeInsets.symmetric(
                                horizontal: w / 40, vertical: h / 70),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: kbuttionColour,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppTextNunito(
                                  text: 'Upgrade Now ',
                                  style: AppTextstyle.whitemid,
                                ),
                                Icon(Icons.arrow_forward_ios,
                                    color: Colors.white, size: h / 60)
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: h / 20),
                    Container(
                      height: h / 11,
                      width: w / 1.1,
                      padding: EdgeInsets.all(h / 80),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTextNunito(
                              text: 'Premium Membership',
                              style: AppTextstyle.blackverysmall),
                          AppTextNunito(
                              text: 'Unlock advanced features',
                              style: AppTextstyle.blackmidlight),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: h / 50),

                // Customize Your Matches Section
                Row(
                  children: [
                    Container(
                      width: w / 1.8,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTextNunito(
                            text: 'Customize Your Matches',
                            style: AppTextstyle.blacklightt16,
                          ),
                          AppTextNunito(
                            text:
                            'Set preferences to get better match suggestions.',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                    SizedBox(width: w / 50),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PartnerprefrenceView(),
                          ),
                        );
                        // Get.to(FamilyMeeting());
                      },
                      child: Container(
                        width: w / 3.2,
                        padding: EdgeInsets.symmetric(
                            horizontal: w / 40, vertical: h / 70),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: kbuttionColour,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppTextNunito(
                              text: 'Customize',
                              style: AppTextstyle.whitemid,
                            ),
                            Icon(Icons.arrow_forward_ios,
                                color: Colors.white, size: h / 60)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: h / 50),
                // Show Availability Section for Females Only
                if (controller.currentUserGender.toLowerCase() == 'female') ...[
                  SizedBox(height: h / 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('My Availability', style: AppTextstyle.primarysmall),
                      TextButton(
                        onPressed: () {
                          Get.to(EditFemaleSlotScreen());
                        },
                        child: Text('Edit Availability', style: AppTextstyle.greysmallunderline),
                      ),
                    ],
                  ),
                  Obx(() {
                    if (controller.availability.isNotEmpty) {
                      // Display availability cards if data is available
                      return Column(
                        children: controller.availability.map((availabilityItem) {
                          return AvailabilityFemaleScheduleCard(
                            sessionType: 'Pre-Marital Consultations',
                            availableDates: [
                              {
                                'date': availabilityItem['date'],
                                'times': availabilityItem['timeSlots'],
                              },
                            ],
                            onEditTap: () {
                              print('Edit Availability');
                              Get.to(EditFemaleSlotScreen());
                            },
                          );
                        }).toList(),
                      );
                    } else {
                      // Show button if no availability data is found
                      return Column(
                        children: [
                          Text("Add your available slot to let others know when you're ready for a call. This helps in setting up meetings at your convenience.",
                            style: AppTextstyle.greysmall15,),
                          SizedBox(height: h/90,),
                          CustomButton(
                            text: "Add Availability",
                            onTap: () {
                              Get.to(EditFemaleSlotScreen());
                            },
                            height: h/25,
                            width: w/2.5,
                            textStyle: AppTextstyle.whitemid,
                          ),
                        ],
                      );
                    }
                  }),
                ],
                // Profile Section
                AppTextRoboto(text: "Profile", style: AppTextstyle.blackmidlight),
                SizedBox(height: h / 90),
                // Profile completion section here...

                // New Matches Section
                sectionHeading('New Matches', 'Discover potential matches', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MyMatchesScreenView(),
                    ),
                  );
                }),
                const SizedBox(height: 8),
                // horizontalList(h, w, controller.newMatches),
                // Inside your Obx widget
                Obx(() {
                  if (controller.matches.isEmpty) {
                    return Center(child: Text("No matches available"));
                  }
                  return Container(
                    height: h / 3, // Adjust as needed
                    child: horizontalList(h, w, controller.matches),
                  );
                }),
                // Obx(() {
                //   return Container(height: h/5,
                //     child: ListView.builder(
                //       shrinkWrap: true,
                //       itemCount: controller.matches.length,
                //       itemBuilder: (context, index) {
                //         final profile = controller.matches[index];
                //         return ListTile(
                //           leading: CircleAvatar(backgroundImage: AssetImage(profile.image)),
                //           title: Text(profile.name),
                //           subtitle: Text("${profile.age} years old, ${profile.countryOfResidence}"),
                //         );
                //       },
                //     ),
                //   );
                // }),

                const SizedBox(height: 16),

                // Recent Views Section
                sectionHeading('Recent Views', 'See who viewed your profile', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RecentProfileView(),
                    ),
                  );
                }),
                const SizedBox(height: 8),
                horizontalList(h, w, controller.recentViews),
                // New Matches Section



              ],
            ),
          ),
        );
      }),
    );
  }

  // Helper function to create horizontal lists like New Matches and Recent Views
  // Helper function to create horizontal lists for New Matches and Recent Views
  Widget horizontalList(double h, double w, List<Profile> profiles) {
    return SizedBox(
      height: h / 3,
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: profiles.length,
        itemBuilder: (context, index) {
          final profile = profiles[index]; // profile should be a Profile object
          print(profile.name + "1212121");

          return Container(
            decoration: BoxDecoration(border: Border.all(color: Colors.black12)),
            width: w * 0.38,
            margin: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () async {
                await navigateToUserProfile(profile);
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Image
                  Stack(
                    children: [
                      Container(
                        height: h * 0.17,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: DecorationImage(
                            image: AssetImage(profile.image),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: h / 7,
                        child: Container(
                          padding: EdgeInsets.only(left: h / 90,bottom: h/70),
                          alignment: Alignment.centerLeft,
                          height: h / 20,
                          width: w * 0.4,
                          color: Colors.black12,
                          child: Center(
                            child: AppTextNunito(
                              text: profile.name,
                              style: AppTextstyle.whitesmall,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: h / 90),
                  // Profile Details
                  Container(
                    height: h/14,
                    padding: EdgeInsets.only(left: h / 90),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTextNunito(
                          text: '${profile.age} yrs',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        AppTextNunito(
                          text: profile.details,
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(h / 90),
                    child: Container(
                      alignment: Alignment.center,
                      height: h / 20,
                      width: w / 2.8,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.orange, width: 2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: AppTextNunito(
                        text: 'Visit Profile',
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
// Async function to fetch profile data and navigate
  Future<void> navigateToUserProfile(dynamic profile) async {
    // Fetch the uid and check if it exists
    final userId = profile.userID;
    if (userId != null) {
      // Navigate to the user profile screen
      await Get.toNamed("/user-profile-detail-screen", arguments: userId);
    } else {
      print("Error: User ID is null.");
    }
  }
}
