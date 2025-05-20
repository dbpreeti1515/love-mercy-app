

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/MyScheduled/mySchedulecCallController.dart';
import 'package:inloveandmercy/app/modules/recentProfile/recentProfileView.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/match_preference_screen.dart';
import 'package:intl/intl.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

import '../../../../appDrawer.dart';
import '../../../../notificationScreen.dart';
import '../../../data/Model/Profiles.dart';
import '../../../utils/appColour.dart';
import '../../FamilyScreen/FamilyMeeting.dart';
import '../../MyScheduled/myScheduleCallScreen.dart';
import '../../editFemaleSlot/editFemaleSlotView.dart';
import '../../femaleVideoCall/joincall.dart';
import '../../femaleVideoCall/videocall.dart';
import '../../likesProfile/interestShown.dart';
import '../../likesProfile/myLikes.dart';
import '../../myMatchesScreen/views/my_matches_screen_view.dart';
import '../../notificationservice/notificationService.dart';
import '../../partner/PartnerPrefrence.dart';
import '../../profileCreationScreen/views/profile_creation_screen_view.dart';
import '../../session_Management/sessionManagement.dart';
import '../controllers/home_screen_controller.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  HomeScreenView({super.key});
  final myscheduleCallController = MyschedulecallController();

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;
    Get.put(HomeScreenController());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.reloadData();
    });
    // controller.reloadData();
    return Scaffold(
      drawer: CustomDrawer(),
      appBar: AppBar(centerTitle: false,
        backgroundColor: kPrimaryColor,
        title: Obx(() => InkWell(
          onTap: () async {

              final sessionManager = SessionManager();
              final session = await sessionManager.getUserSession();

              final userId = session?['userId'] ?? '';
              final userType = session?['userType'] ?? '';

              if (userId.isNotEmpty) {
                print("Navigating to ProfileCreationScreenView with userId: $userId");

                Get.to(
                      () => ProfileCreationScreenView(),
                  arguments: {
                    'userId': userId,
                    'userType': userType,
                  },
                );
              } else {
                print("Error: User ID is empty or session is null");
                Get.snackbar(
                  "Error",
                  "Failed to retrieve user session. Please log in again.",
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
              }
            },

          child: AppTextNunito(
                text: controller.userName.value,
                style: AppTextstyle.whitemidlarge,
              ),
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
          padding: EdgeInsets.symmetric(horizontal: w/25,vertical: h/90),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Section with Avatar and Progress Bar
                // Profile Section with Avatar and Progress Bar
                if (controller.profileCompletion.value < 100) ...[
                  AppTextRoboto(
                    text: "Profile",
                    style: AppTextstyle.blackmidlight,
                  ),
                  SizedBox(height: h / 90),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage(
                          controller.currentUserGender.toLowerCase() == 'male'
                              ? Appimages.maleBadge // Male badge image
                              : Appimages.FemaleBadge,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your profile is ${controller.profileCompletion.value.toStringAsFixed(0)}% completed',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            LinearProgressIndicator(
                              value: controller.profileCompletion.value / 100,
                              backgroundColor: Colors.grey[300],
                              color: Colors.purple,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Complete your profile to get better matches.',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: h / 90),
                  InkWell(
                    onTap: () async {
                      final sessionManager = SessionManager();
                      final session = await sessionManager.getUserSession();

                      final userId = session?['userId'] ?? '';
                      final userType = session?['userType'] ?? '';

                      if (userId.isNotEmpty) {
                        print("Navigating to ProfileCreationScreenView with userId: $userId");

                        Get.to(
                              () => ProfileCreationScreenView(),
                          arguments: {
                            'userId': userId,
                            'userType': userType,
                          },
                        );
                      } else {
                        print("Error: User ID is empty or session is null");
                        Get.snackbar(
                          "Error",
                          "Failed to retrieve user session. Please log in again.",
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                      }
                    },

                    child: AppTextRoboto(
                      text: "Edit Profile",
                      style: AppTextstyle.purplelightmid,
                    ),
                  ),
                  SizedBox(height: h / 30),

                ],
                // Upgrade to Premium Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    controller.subscriptionStatus == 'active'
                        ? SizedBox.shrink()
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Space between elements
                              // SizedBox(height: h / 80),

                              // Row for subscription upgrade details
                              Row(
                                children: [
                                  // Text columns with information about upgrading to premium
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AppTextNunito(
                                        text: 'Upgrade to Premium',
                                        textAlign: TextAlign.start,
                                        style: AppTextstyle.blacklightt16,
                                      ),
                                      AppTextNunito(
                                        text: 'Get access to better matches',
                                        style: TextStyle(
                                            fontSize: 12, color: Colors.grey),
                                      ),
                                    ],
                                  ),

                                  // Space between text and button
                                  SizedBox(width: w / 12),

                                  // Button for upgrading subscription
                                  GestureDetector(
                                    onTap: () {
                                      // Navigate to subscription screen
                                      Get.toNamed('/my-subcription-screen');
                                    },
                                    child: Container(
                                      width: w / 2.7,
                                      alignment: Alignment.center,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: w / 40, vertical: h / 70),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color:
                                            kbuttionColour, // Custom button color
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          AppTextNunito(
                                            text: 'Upgrade Now',
                                            style: AppTextstyle.whitesmall,
                                          ),
                                          Icon(
                                            Icons.arrow_forward_ios,
                                            color: Colors.white,
                                            size: h / 60,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              // Space between sections
                              SizedBox(height: h / 50),

                              // Premium Membership section
                              Container(
                                height: h / 11,
                                width: w / 1.1,
                                padding: EdgeInsets.all(h / 80),
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(color: Colors.grey.shade300),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppTextNunito(
                                      text: 'Premium Membership',
                                      style: AppTextstyle.blackverysmall,
                                    ),
                                    AppTextNunito(
                                      text: 'Unlock advanced features',
                                      style: AppTextstyle.blackmidlight,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: h / 50),
                            ],
                          ),
                    // If subscription is active, return an empty widget (hide this section)


                  ],
                ),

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
                    SizedBox(width: w / 20),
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
                // Show Availability Section for Females Only
                if (controller.currentUserGender.toLowerCase() == 'female') ...[
                  SizedBox(height: h / 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('My Availability', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                      TextButton(
                        onPressed: () {
                          Get.to(EditFemaleSlotScreen());
                        },
                        child: Text('Edit Availability',
                            style:  TextStyle(fontSize: 14, color: Colors.grey),),
                      ),
                    ],
                  ),
                  Obx(() {
                    final Timezone = controller.femaleTimeZone.value;

                    print('Selected Time Zone: $Timezone');  // Debugging line
                    // Debugging line
                    if (controller.availability.isNotEmpty) {
                      // Display availability cards if data is available
                      return Column(
                        children:
                            controller.availability.map((availabilityItem) {
                          // Extract the date string from the map
                          final parsedDate =
                              DateTime.parse(availabilityItem['date']);



                          final formattedDate = DateFormat('MMM d, yyyy')
                              .format(parsedDate);

                          return AvailabilityFemaleScheduleCard(
                            sessionType: 'Pre-Marital Consultations',
                            // TimeZone: Timezone.toString(),
                            availableDates: [
                              {
                                'date': formattedDate,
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
                          Text(
                            "Add your available slot to let others know when you're ready for a call. This helps in setting up meetings at your convenience.",
                            style: AppTextstyle.greysmall15,
                          ),
                          SizedBox(
                            height: h / 90,
                          ),
                          CustomButton(
                            text: "Add Availability",
                            onTap: () {
                              Get.to(EditFemaleSlotScreen());
                            },
                            height: h / 25,
                            width: w / 2.5,
                            textStyle: AppTextstyle.whitemid,
                          ),
                        ],
                      );
                    }
                  }),
                ],
                // Profile Section
                // AppTextRoboto(
                //     text: "Profile", style: AppTextstyle.blackmidlight),
                SizedBox(height: h / 90),
                // Profile completion section here...
                // My Schedule Call Section
                Obx(() {
                  if (controller.scheduledCalls.isNotEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sectionHeading('Scheduled Matrimony Calls', 'See your matrimonial conversations', () {
                          Get.to(MyScheduleCallScreen());
                        }),
                        const SizedBox(height: 8),
                        Container(child: scheduledCallsList(h, w)),
                        const SizedBox(height: 8),
                      ],
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                }),

                const SizedBox(height: 8),



                // My Matches Section
                Obx(() {
                  if (controller.matches.isNotEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sectionHeading('Potential Fit', 'Discover potential life partners', () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => MyMatchesScreenView()));
                        }),
                        const SizedBox(height: 8),
                        Container(height: h / 3, child: horizontalList(h, w, controller.matches)),
                        const SizedBox(height: 16),
                      ],
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                }),
                const SizedBox(height: 16),
                sectionHeading('Profiles I am Considering', 'Profiles you’ve shown interest in', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MyLikesScreenView(),
                    ),
                  );
                }),
                const SizedBox(height: 8),
                // horizontalList(h, w, controller.newMatches),
                // Inside your Obx widget
                Obx(() {
                  if (controller.likes.isEmpty) {
                    return Center(child: Text("No likes profiles available"));
                  }
                  return Container(
                    height: h / 3, // Adjust as needed
                    child: horizontalList(h, w, controller.likes),
                  );
                }),
                const SizedBox(height: 16),
                // Liked Me Section
                Obx(() {
                  if (controller.Profilelikesme.isNotEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sectionHeading('Considering Me ', 'Profiles showing interest in you', () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Interestshown()));
                        }),
                        const SizedBox(height: 8),
                        Container(height: h / 3, child: horizontalList(h, w, controller.Profilelikesme)),
                        const SizedBox(height: 16),
                      ],
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                }),
                const SizedBox(height: 16),
                // Recent Views Section
                Obx(() {
                  if (controller.recentViews.isNotEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sectionHeading('Profiles I’ve Viewed', 'See the profiles you’ve visited', () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => RecentProfileView()));
                        }),
                        const SizedBox(height: 8),
                        Container(height: h / 3, child: horizontalList(h, w, controller.recentViews)),
                        const SizedBox(height: 16),
                      ],
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                }),
                const SizedBox(height: 8),

                sectionHeadingNormal('Tailored Marriage Matches', 'Start meaningful connections today',),

                const SizedBox(height: 8),
                Obx(() {
                  if (controller.AllProfilesViews.isEmpty) {
                    return Center(child: Text("No Profiles available"));
                  }
                  return Container(
                    height: h / 3, // Adjust as needed
                    child: horizontalList(h, w, controller.AllProfilesViews),
                  );
                }),
                // Recent Views Section



                // New Matches Section
              ],
            ),
          ),
        );
      }),
    );
  }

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
            decoration:
                BoxDecoration(border: Border.all(color: Colors.black12)),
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
                              image: profile.image.startsWith('http') || profile.image.startsWith('https')
                                  ? NetworkImage(profile.image) as ImageProvider
                                  : AssetImage(profile.image) as ImageProvider,
                              fit: BoxFit.fill,
                              onError: (exception, stackTrace) {
                                print("Error loading image: $exception");
                              },
                            ),
                        ),
                      ),
                      Positioned(
                        top: h / 7,
                        child: Container(
                          padding:
                              EdgeInsets.only(left: h / 90, bottom: h / 70),
                          // alignment: Alignment.centerLeft,
                          height: h / 20,
                          width: w * 0.4,
                          color: Colors.black12,
                          child: AppTextNunito(textAlign: TextAlign.center,
                            text: profile.name.capitalize ?? '',
                            style: AppTextstyle.whitesmall,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: h / 90),
                  // Profile Details
                  Container(
                    height: h / 14,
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
                        border: Border.all(color: Colors.orange, width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: AppTextNunito(
                        text: 'See Bio',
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
  Future<void> navigateToUserProfile(dynamic profile) async {
    // Step 1: Clear the previous userId (if stored in a local variable)
    String userId = "";  // Reset the userId before fetching the new one
    print("User id before clearing: $userId");

    // Step 2: Fetch the new userId from the profile
    final newUserId = profile.userID;

    if (newUserId != null) {
      // Step 3: Now that we have the new userId, navigate to the user profile screen
      userId = newUserId;  // Set the userId to the new one
      print("User id After clearing: $userId");

      await Get.toNamed("/user-profile-detail-screen", arguments: userId);
    } else {
      // Handle the case where userId is null
      print("Error: User ID is null.");
    }
  }

  Widget scheduledCallsList(double h, double w) {
    String _formatDate(String originalDate) {
      try {
        final parsedDate = DateTime.parse(originalDate);
        // List of month names
        const monthNames = [
          'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
        ];

        String monthName = monthNames[parsedDate.month - 1];
        return "$monthName ${parsedDate.day}, ${parsedDate.year}";
      } catch (e) {
        print("Error parsing date: $e");
        return originalDate; // Return the original date if parsing fails
      }
    }

    final MyScheduledCallController = MyschedulecallController();

    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator()); // Show loading indicator
      }
      if (controller.scheduledCalls.isEmpty) {
        return Center(child: Text('No scheduled calls available.'));
      }

      // Get today's date in 'yyyy-MM-dd' format to match with the dates in scheduledCalls
      String todayDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

      // Filter the scheduled calls to show only today's meetings
      var todaysScheduledCalls = controller.scheduledCalls.where((call) {
        String callDate = call['date'] as String? ?? '';
        return callDate == todayDate; // Compare the date with today's date
      }).toList();

      if (todaysScheduledCalls.isEmpty) {
        return Center(child: Text('No meetings scheduled for today.'));
      }

      return ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: todaysScheduledCalls.length,
        itemBuilder: (context, index) {
          var call = todaysScheduledCalls[index];
          String requestedByName = call['requestedByName'] as String? ?? 'Unknown';
          String formattedDate = _formatDate(call['date'] as String? ?? 'Unknown');
          String initial = requestedByName.isNotEmpty ? requestedByName[0] : 'N/A';

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 5,  // Add shadow to the card for better visibility
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,  // Set background color to white
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: h / 90, vertical: h / 90),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleAvatar(
                          backgroundColor: kPrimaryColor,
                          radius: 30,
                          child: Text(
                            initial.capitalize ?? "",  // Display the first letter of `requestedByName`
                            style: AppTextstyle.whitemidlarge,
                          ),
                        ),
                        SizedBox(width: w / 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                requestedByName.capitalize ?? "",  // Display full name
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,  // Change text color to black for readability on white background
                                ),
                              ),
                              Text(
                                'Call requested by ${requestedByName.capitalize}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54,  // Slightly lighter text color
                                ),
                              ),
                              Wrap(
                                spacing: 5,
                                children: [
                                  Text(
                                    formattedDate,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  Text(
                                    call['time'] as String? ?? 'No Time',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              call['scheduledById'] == controller.loggedInUserid
                                  ? SizedBox()
                                  : Row(
                                children: [
                                  Text(
                                    "Schedule With: ",
                                    style: AppTextstyle.blacksmall12,
                                  ),
                                  Text(
                                    call['scheduledByName'] != null
                                        ? call['scheduledByName'][0].toUpperCase() + call['scheduledByName'].substring(1).toLowerCase()
                                        : '',
                                    style: AppTextstyle.primarysmall16,
                                  ),
                                ],
                              ),
                              SizedBox(height: h / 90),
                            ],
                          ),
                        ),
                      ],
                    ),

                  ],
                ),
              ),
            ),
          );
        },
      );
    });
  }


}
void _showConfirmationDialog(BuildContext context,
    {required String title,
      required String content,
      required VoidCallback confirmAction}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
              confirmAction(); // Execute the confirmed action
            },
            child: const Text('Confirm'),
          ),
        ],
      );
    },
  );
}