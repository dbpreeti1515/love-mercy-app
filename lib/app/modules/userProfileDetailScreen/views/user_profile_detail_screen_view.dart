import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/mySubcriptionScreen/views/my_subcription_screen_view.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:intl/intl.dart';
import '../../../../navbar.dart';
import '../../notificationservice/notificationService.dart';
import '../../requestCallUser/requestUserCallView.dart';
import '../controllers/user_profile_detail_screen_controller.dart';

class UserProfileDetailScreenView
    extends GetView<UserProfileDetailScreenController> {
  const UserProfileDetailScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    Get.put(UserProfileDetailScreenController());

    return Scaffold(
        appBar: AppBar(
          backgroundColor: kPrimaryColor,
          title: Obx(() => Text(
            controller.user['name'] ?? 'Profile',
            style: AppTextstyle.whitemidlarge,
          )),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            onPressed: () {
              Get.back();
            },
          ),
          actions: [
            // Popup menu button for Report option
        PopupMenuButton<String>(
        onSelected: (String value) {
    if (value == 'report') {
    // Report the user
    _showReportDialog(context, controller.user['uid']);
    } else if (value == 'block') {
    // Block the user
    _showBlockConfirmationDialog(context, controller.user['uid']);
    }
    },
      itemBuilder: (BuildContext context) {
        return [
          PopupMenuItem<String>(
            value: 'report',
            child: Row(
              children: const [
                Icon(Icons.report, color: Colors.red),
                SizedBox(width: 8),
                Text('Report'),
              ],
            ),
          ),
          PopupMenuItem<String>(
            value: 'block',
            child: Row(
              children: const [
                Icon(Icons.block, color: Colors.black),
                SizedBox(width: 8),
                Text('Block'),
              ],
            ),
          ),
        ];
      },
      icon: const Icon(
        Icons.more_vert, // Three dots icon
        color: Colors.white,
      ),
    ),

          ],
        ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        // controller.membershipStatus.value == 'inactive'
        if (controller.membershipStatus.value == 'inactive') {
          return _buildInactiveMembershipScreen(height, width);
        }

        final user = controller.user.value as Map<String, dynamic>;
        int age = 0;
        if (user['dateOfBirth'] != null) {
          if (user['dateOfBirth'] is Timestamp) {
            DateTime birthDate = (user['dateOfBirth'] as Timestamp).toDate();
            age = _calculateAge(birthDate);
          } else if (user['dateOfBirth'] is String) {
            try {
              DateTime birthDate =
                  DateFormat('MM/dd/yyyy').parse(user['dateOfBirth']);
              age = _calculateAge(birthDate);
            } catch (e) {
              print("Error parsing date string: $e");
            }
          }
        }
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.05, vertical: height * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileHeader(user, width, height, context),
              const SizedBox(height: 20),
              _buildSectionTitle('About Bio'),
              Text(
                user['personalSummary'] ?? 'No bio available.',
                style: AppTextstyle.blacksmallnormal,
              ),
              SizedBox(
                height: height * 0.02,
              ),
              if (user['gender'] == 'Female' && user['hijabStatus'] != null)
                Row(
                  children: [
                    Text(
                      "Are you wearing a Hijab?:",
                      style: AppTextstyle.primarysmall,
                    ),
                    SizedBox(
                      width: width * 0.02,
                    ),
                    Text(
                      user['hijabStatus'] ?? 'Not provided',
                      style: AppTextstyle.blacksmall,
                    ),
                  ],
                ),

              const SizedBox(height: 20),
              _buildSectionTitle('Basic Details'),
              _buildDetailRow(Appimages.femaleicon, user['gender'] ?? 'N/A'),
              _buildDetailRow(Appimages.calendericon, '${age} yrs'),
              _buildDetailRow(Appimages.single, user['maritalStatus'] ?? 'N/A'),
              _buildDetailRow(Appimages.children,
                  '${user['numberOfChildren'] ?? 'N/A'} children'),
              _buildDetailRow(Appimages.eyes, user['eyeColor'] ?? 'N/A'),
              if (user['bodyType'] != null && user['bodyType'] != '')
                _buildDetailRow(
                    Appimages.editprofile, user['bodyType'] ?? 'N/A'),
              // if (user['gender'] == 'Female' && user['hijabStatus'] != null)
              // _buildDetailRow(Appimages.hijab, user['hijabStatus'] ?? 'N/A'),

              const SizedBox(height: 20),
              _buildSectionTitle('Location'),
              _buildDetailRow(Appimages.residence,
                  'Country of Residence: ${user['countryOfResidence'] ?? 'N/A'}'),
              const SizedBox(height: 20),
              _buildSectionTitle('Education & Occupation'),
              _buildDetailRow(Appimages.bachlor, user['education'] ?? 'N/A'),
              _buildDetailRow(Appimages.freelance, user['occupation'] ?? 'N/A'),
              const SizedBox(height: 20),
              _buildSectionTitle('Lifestyle'),
              _buildLifestyleChips(height, user),
              const SizedBox(height: 20),
              _buildActionButtons(context, height, width, user['uid']),

            ],
          ),
        );
      }),
    );
  }
  void _showBlockConfirmationDialog(BuildContext context, String userId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Block User'),
          content: Text('Are you sure you want to block this user?'),
          actions: [
            TextButton(
              onPressed: () {
                // Call the block function
                blockUser(userId, controller.loggedInUserId.value,context);
                Navigator.pop(context); // Close the dialog
              },
              child: Text('Yes'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
              },
              child: Text('No'),
            ),
          ],
        );
      },
    );
  }

  void _showReportDialog(BuildContext context, String swipedUserId) {
    TextEditingController reportController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Report User"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Please enter the reason for reporting this profile:"),
              TextField(
                controller: reportController,
                decoration: InputDecoration(hintText: "Enter reason"),
                maxLines: 3,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                String reason = reportController.text.trim();
                if (reason.isNotEmpty) {
                  // Handle the report (e.g., send to backend)
                  await _reportUser(swipedUserId, reason);
                  Navigator.pop(context); // Close the dialog
                } else {
                  Get.snackbar("Error", "Please provide a reason for reporting.");
                }
              },
              child: Text("Report"),
            ),
          ],
        );
      },
    );
  }
  Future<void> blockUser(String blockedUserId, String loggedInUserId, BuildContext context) async {
    try {
      // Show loading dialog
      Get.dialog(
        Center(child: CircularProgressIndicator()),
        barrierDismissible: false, // Prevent dismissing manually
      );

      // Retrieve the blocked user's document
      DocumentReference blockedUserRef = FirebaseFirestore.instance.collection('users').doc(blockedUserId);
      DocumentSnapshot blockedUserDoc = await blockedUserRef.get();

      // If the blocked user document does not exist, create it
      if (!blockedUserDoc.exists) {
        // Create the blocked user's document with necessary fields
        await blockedUserRef.set({
          'blockedByUsers': [loggedInUserId], // Initialize with the logged-in user ID
          'blockedUsers': [], // Initialize with an empty array
          'timestamp': FieldValue.serverTimestamp(), // Optional: Timestamp of block creation
        });
      }

      // Retrieve the logged-in user's document
      DocumentReference loggedInUserRef = FirebaseFirestore.instance.collection('users').doc(loggedInUserId);
      DocumentSnapshot loggedInUserDoc = await loggedInUserRef.get();

      if (!loggedInUserDoc.exists) {
        print("Logged-in user not found.");
        Get.back(); // Close the loading dialog
        return;
      }

      // Get the likedProfiles and matches of both users
      Map<String, dynamic> loggedInUserData = loggedInUserDoc.data() as Map<String, dynamic>;
      List<dynamic> loggedInUserLikedProfiles = loggedInUserData.containsKey('likedProfiles') ? loggedInUserData['likedProfiles'] : [];
      List<dynamic> loggedInUserMatches = loggedInUserData.containsKey('matches') ? loggedInUserData['matches'] : [];

      Map<String, dynamic> blockedUserData = blockedUserDoc.data() as Map<String, dynamic>;
      List<dynamic> blockedUserLikedProfiles = blockedUserData.containsKey('likedProfiles') ? blockedUserData['likedProfiles'] : [];
      List<dynamic> blockedUserMatches = blockedUserData.containsKey('matches') ? blockedUserData['matches'] : [];

      // ✅ Firestore Batch Operation for Atomicity
      WriteBatch batch = FirebaseFirestore.instance.batch();

      // Remove blocked user from logged-in user's likedProfiles and matches if they exist
      if (loggedInUserLikedProfiles.contains(blockedUserId)) {
        batch.update(loggedInUserRef, {
          'likedProfiles': FieldValue.arrayRemove([blockedUserId]),
        });
      }

      if (loggedInUserMatches.contains(blockedUserId)) {
        batch.update(loggedInUserRef, {
          'matches': FieldValue.arrayRemove([blockedUserId]),
        });
      }

      // Remove logged-in user from blocked user's likedProfiles and matches if they exist
      if (blockedUserLikedProfiles.contains(loggedInUserId)) {
        batch.update(blockedUserRef, {
          'likedProfiles': FieldValue.arrayRemove([loggedInUserId]),
        });
      }

      if (blockedUserMatches.contains(loggedInUserId)) {
        batch.update(blockedUserRef, {
          'matches': FieldValue.arrayRemove([loggedInUserId]),
        });
      }

      // Block the user: Add blockedUserId to the logged-in user's blockedUsers array
      batch.update(loggedInUserRef, {
        'blockedUsers': FieldValue.arrayUnion([blockedUserId]),
      });

      // Add loggedInUserId to the blocked user's blockedByUsers array
      batch.update(blockedUserRef, {
        'blockedByUsers': FieldValue.arrayUnion([loggedInUserId]),
      });

      // Commit the batch operation
      await batch.commit();

      // Show success message
      Get.snackbar(
        "User Blocked",
        "You have successfully blocked this user.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        icon: Icon(Icons.block, color: Colors.white),
      );

      // Close the loading dialog
      Get.back();

      // Navigate back to the home page after a short delay to ensure the snackbar is visible
      Future.delayed(Duration(seconds: 2), () {
        Get.offAll(() => CustomNavigationBar()); // Replace HomePage() with your actual home page widget
      });

    } catch (e) {
      print("Error blocking user: $e");
      Get.back(); // Close the loading dialog
      Get.snackbar(
        "Error",
        "Failed to block the user.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: Icon(Icons.error, color: Colors.white),
      );
    }
  }


  Future<void> _reportUser(String swipedUserId, String reason) async {
    try {
      // Assuming you have a collection called 'reports' to store reports
      await FirebaseFirestore.instance.collection('reports').add({
        'reportedUserId': swipedUserId,
        'reportedBy': controller.loggedInUserId.value,
        'reason': reason,
        'timestamp': FieldValue.serverTimestamp(),
      });

      Get.snackbar("Report Submitted", "Thank you for your feedback.");
    } catch (e) {
      print("Error reporting user: $e");
      Get.snackbar("Error", "Failed to report the user.");
    }
  }

  Widget _buildProfileHeader(Map<String, dynamic> user, double width,
      double height, BuildContext context) {
    // Initialize age variable
    int age = 0;

    // Calculate age based on the format of dateOfBirth
    if (user['dateOfBirth'] != null) {
      if (user['dateOfBirth'] is Timestamp) {
        DateTime birthDate = (user['dateOfBirth'] as Timestamp).toDate();
        age = _calculateAge(birthDate);
      } else if (user['dateOfBirth'] is String) {
        try {
          DateTime birthDate =
              DateFormat('MM/dd/yyyy').parse(user['dateOfBirth']);
          age = _calculateAge(birthDate);
        } catch (e) {
          print("Error parsing date string: $e");
        }
      }
    }

    // Set profile image based on gender
    String profileImage =
        (user['userAvtarUrl'] != null && user['userAvtarUrl'].isNotEmpty)
            ? user['userAvtarUrl'] // Use the network image if available
            : (user['gender']?.toLowerCase() == 'male'
                ? Appimages.maleBadge // Default male avatar
                : Appimages.FemaleBadge); // Default female avatar

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: profileImage.startsWith('http') ||
                  profileImage.startsWith('https')
              ? Image.network(
                  user['userAvtarUrl'],
                  height: height / 1.8,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => Icon(
                    Icons.broken_image,
                    size: 50,
                    color: Colors.grey,
                  ),
                )
              : Image.asset(
                  profileImage,
                  height: height / 1.8,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [
                  kPrimaryColor.withOpacity(0.008),
                  kPrimaryColor.withOpacity(0.08),
                  kPrimaryColor.withOpacity(0.5),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.6, 1.0],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 10,
          left: 10,
          right: 10,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${user['name'] ?? 'User'}, ${age} yrs',
                    style: AppTextstyle.whitemidlarge),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            '${user['height'] ?? 'N/A'} ${user['heightUnit'] ?? ''}, ${user['ethnicity'] ?? ''}',
                            style:
                                TextStyle(color: Colors.white, fontSize: 14)),
                        // Text('${user['city'] ?? 'N/A'}, ${user['state'] ?? ''}',
                        //     style: TextStyle(color: Colors.white, fontSize: 14)),
                        Text('${user['countryOfResidence'] ?? 'N/A'}',
                            style:
                                TextStyle(color: Colors.white, fontSize: 14)),
                      ],
                    ),
                    if (user['gender']?.toLowerCase() == 'female')
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      RequestUserCallView(user['uid'])));
                        },
                        child: CircleAvatar(
                          radius: height / 30,
                          backgroundColor: Colors.white,
                          child: SvgPicture.asset(Appimages.calender),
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

// Helper function to calculate age from DateTime
  int _calculateAge(DateTime birthDate) {
    DateTime today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(title, style: AppTextstyle.primaryMid),
    );
  }

  Widget _buildDetailRow(String svgAssetPath, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.white,
              child: SvgPicture.asset(
                svgAssetPath,
                height: 20,
                width: 20,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildLifestyleChips(double height, Map<String, dynamic> user) {
    List<String> hobbies = List<String>.from(user['selectedHobbies'] ?? []);
    String smokingStatus = user['smokingStatus'] ?? 'Non-Smoker';

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        // Display smoking status chip
        _buildSmokingChip(height, smokingStatus),

        // Display hobbies with icons
        ...hobbies.map((hobby) => _buildHobbyChip(height, hobby)).toList(),
      ],
    );
  }

  Widget _buildHobbyChip(double height, String hobby) {
    // Define icons for specific hobbies
    final Map<String, String> hobbyIcons = {
      "Drawing": Appimages.drawing,
      "Gardening": Appimages.gardening,
      "Reading": Appimages.reading,
      "Photography": Appimages.photography,
      "Cooking": Appimages.cooking,
      "Skin Care": Appimages.skincare,
      "Yoga": Appimages.yoga,
      "Traveling": Appimages.travelling,
      "Shopping": Appimages.shopping,
      "Board Games": Appimages.boardgame,
      "Video Games": Appimages.videogame,
      "Card Game": Appimages.card,
      "Long Drive": Appimages.longdrive,
      "Music": Appimages.music,
      "Trading": Appimages.trading,
      "Writing": Appimages.writting,
    };

    // Get the icon for the hobby
    String? hobbyIconPath = hobbyIcons[hobby];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orange, width: 1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hobbyIconPath != null)
            Padding(
              padding: const EdgeInsets.only(right: 5),
              child: Image.asset(
                hobbyIconPath,
                height: 16,
                width: 16,
              ),
            ),
          Text(
            hobby,
            style: TextStyle(
                color: Colors.orange,
                fontSize: 12,
                fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildSmokingChip(double height, String smokingStatus) {
    // Define icons for smoking status
    String smokingIconPath = smokingStatus == "Yes"
        ? 'assets/hobby/smoking.png' // Path for smoker icon
        : 'assets/hobby/smoking.png'; // Path for non-smoker icon

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orange, width: 1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 5),
            child: Image.asset(
              smokingIconPath,
              height: 16,
              width: 16,
            ),
          ),
          Text(
            smokingStatus == "Yes" ? "Smoker" : "Non-Smoker",
            style: TextStyle(
                color: Colors.orange,
                fontSize: 12,
                fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildChips(double height, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orange, width: 1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Image.asset(
          //   assetImagePath,
          //   height: 20,
          //   width: 20,
          // ),
          const SizedBox(width: 5),
          AppTextNunito(text: text, style: AppTextstyle.orangelight),
        ],
      ),
    );
  }

  Widget _buildActionButtons(
      BuildContext context, double height, double width, String swipedUserId) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          children: [
            InkWell(
              onTap: () async {
                await addToPassedProfiles(
                  swipedUserId,
                  controller.loggedInUserId.value,
                  controller.loggedInUserName.value,
                  controller.loggedInUserGender.value,
                );
                Navigator.of(context).pop(); // Close the bottom sheet
              },
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: height / 25,
                  backgroundColor: kwhiteColor,
                  child: SvgPicture.asset(
                    "assets/images/cross.svg",
                    height: height / 25,
                    width: height / 25,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),
            AppTextNunito(
              text: "Pass",
              style: const TextStyle(
                color: Colors.red,
                height: 1.2,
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
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: InkWell(
                onTap: () {
                  _showInterestedBottomSheet(
                      context, height, width, swipedUserId);
                  // addToMatches( user['personalSummary']);
                },
                child: CircleAvatar(
                  radius: height / 25,
                  backgroundColor: kwhiteColor,
                  child: Image.asset(
                    "assets/images/heart.png",
                    height: height / 25,
                    width: height / 25,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),
            AppTextNunito(
              text: "Interested",
              style: const TextStyle(
                color: kPrimaryColor,
                height: 1.2,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> addToMatches(String swipedUserId, String loggedInUserId,
      String loggedInUserName, String loggedInUserGender) async {
    try {
      // Show loading dialog
      Get.dialog(
        Center(child: CircularProgressIndicator()),
        barrierDismissible: false, // Prevent dismissing manually
      );

      // Retrieve the swiped user's document
      DocumentSnapshot swipedUserDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(swipedUserId)
          .get();

      if (!swipedUserDoc.exists) {
        print("User not found.");
        Get.back(); // Close the loading dialog
        return;
      }

      Map<String, dynamic> userData =
      swipedUserDoc.data() as Map<String, dynamic>;
      List<dynamic> messageRequests = userData.containsKey('messageRequests')
          ? userData['messageRequests']
          : [];
      List<dynamic> likedProfiles =
      userData.containsKey('likedProfiles') ? userData['likedProfiles'] : [];

      // ✅ Check if an interest request was already sent
      bool alreadySent = messageRequests
          .any((request) => request['senderId'] == loggedInUserId);

      if (alreadySent) {
        print("Interest already sent.");
        Get.back(); // Close the loading dialog
        Get.snackbar(
          "Interest Already Sent",
          "You have already shown interest in this profile. Please wait for approval.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          icon: Icon(Icons.info, color: Colors.white),
        );
        return;
      }

      // ✅ Prepare the interest message
      String interestMessage = loggedInUserGender == "Male"
          ? "Asalaamu Alaikum, I am interested to talk to you for marriage inshaAllah. Please provide dates and times for a video call and make sure you bring your Wali with you in the meeting. - $loggedInUserName"
          : "Asalaamu Alaikum I am interested in your profile and would like to speak with you for the intention of marriage insha’Allah. View my profile. - $loggedInUserName";

      String formattedDateTime =
      DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

      // ✅ Firestore Batch Operation for Atomicity
      WriteBatch batch = FirebaseFirestore.instance.batch();

      // Add to Liked Profiles first
      DocumentReference loggedInUserRef =
      FirebaseFirestore.instance.collection('users').doc(loggedInUserId);
      batch.update(loggedInUserRef, {
        'likedProfiles': FieldValue.arrayUnion([swipedUserId])
      });

      // Check if mutual like exists
      bool isMutualLike = likedProfiles.contains(loggedInUserId);
      if (isMutualLike) {
        DocumentReference swipedUserRef =
        FirebaseFirestore.instance.collection('users').doc(swipedUserId);

        batch.update(loggedInUserRef, {
          'matches': FieldValue.arrayUnion([swipedUserId])
        });

        batch.update(swipedUserRef, {
          'matches': FieldValue.arrayUnion([loggedInUserId])
        });
      }

      // Add message request in Firestore
      DocumentReference swipedUserRef =
      FirebaseFirestore.instance.collection('users').doc(swipedUserId);
      batch.update(swipedUserRef, {
        'matchedBy': FieldValue.arrayUnion([loggedInUserId]),
        'messageRequests': FieldValue.arrayUnion([
          {
            'senderId': loggedInUserId,
            'senderName': loggedInUserName,
            'senderGender': loggedInUserGender,
            'message': interestMessage,
            'dateTimeSent': formattedDateTime,
            'status': "Pending",
            'type': "Interest"
          }
        ])
      });

      // Add Notification in Firestore
      DocumentReference notificationRef =
      FirebaseFirestore.instance.collection('Notifications').doc();
      batch.set(notificationRef, {
        'toUserId': swipedUserId,
        'requestedBy': loggedInUserId,
        'RequestSentByUsername': loggedInUserName,
        'message': interestMessage,
        'timestamp': FieldValue.serverTimestamp(),
        'status': 'MessageWaiting',
      });

      // ✅ Commit the batch write
      await batch.commit();

      // ✅ Success message after Firestore save
      Get.back(); // Close loading dialog
      Get.snackbar(
        "Interest Sent",
        "You have shown interest in this profile.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        icon: Icon(Icons.check_circle, color: Colors.white),
      );

      // ✅ Check and send Push Notification (errors here won't show a snackbar)
      try {
        String? deviceToken = userData['deviceToken'];
        String playerid = userData['onesignal_player_id'];
        if (playerid != null && playerid.isNotEmpty) {
          print("player id = $playerid");
          await NotificationService().sendOneSignalNotification(
              playerid.toString(),
              interestMessage,
              "New Message Request! 💖",
              "notification");
          print("✅ Push notification sent successfully.");
        } else {
          print("No player id token found for user");
        }
      } catch (pushError) {
        print("Push notification failed: $pushError");
      }
    } catch (e) {
      print("Error sending request: $e");
      Get.back(); // Close the loading dialog on error
      Get.snackbar(
        "Error",
        "Failed to send interest request.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: Icon(Icons.error, color: Colors.white),
      );
    }
  }


  Future<void> addToPassedProfiles(String swipedUserId, String loggedInUserId,
      String loggedInUserName, String loggedInUserGender) async {
    try {
      // Add the viewed user's ID to the current user's 'passedIds' array
      await FirebaseFirestore.instance
          .collection('users')
          .doc(loggedInUserId)
          .update({
        'passedIds':
            FieldValue.arrayUnion([swipedUserId]), // Add the passed profile ID
      });

      print("Added $swipedUserId to $loggedInUserId's passed profiles list.");
    } catch (e) {
      print("Error adding to passed profiles: $e");
    }
  }

  void _showInterestedBottomSheet(
      BuildContext context, double height, double width, String swipedUserId) {
    final controller = Get.find<UserProfileDetailScreenController>();
    print([
      controller.loggedInUserGender,
      controller.loggedInUserName,
      controller.loggedInUserId
    ]);

    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.0)),
      ),
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "This message will be sent to your interested connections.",
                style: AppTextstyle.primaryMid
                    .copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.shade300, width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.loggedInUserGender.value == "Male"
                              ? "Asalaamu Alaikum I am interested to talk to you for marriage inshaAllah. Please provide dates and times for a video call and make sure you bring your Wali with you in the meeting."
                              : "Asalaamu Alaikum I am interested in your profile and would like to speak with you for the intention of marriage insha’Allah. View my profile ",
                          style: AppTextstyle.blacksmallnormal,
                          textAlign: TextAlign.justify,
                        ),
                        const SizedBox(height: 10),
                        Obx(() => Text(
                              "- ${controller.loggedInUserName.value}",
                              style: AppTextstyle.primarysmall16
                                  .copyWith(fontStyle: FontStyle.italic),
                            )),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: -15,
                    right: -10,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundImage: AssetImage(
                        controller.loggedInUserGender.value == 'Male'
                            ? Appimages
                                .maleBadge // Male avatar if gender is male
                            : Appimages
                                .FemaleBadge, // Female avatar if gender is female
                        // height: 60,
                        // width: 60,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      height: height / 20,
                      width: width / 3.2,
                      decoration: BoxDecoration(
                        border: Border.all(color: kPrimaryColor, width: 2),
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                          child: Text(
                        "Cancel",
                        style: AppTextstyle.primaryMidsmall,
                      )),
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      await addToMatches(
                        swipedUserId,
                        controller.loggedInUserId.value,
                        controller.loggedInUserName.value,
                        controller.loggedInUserGender.value,
                      );
                      Navigator.of(context).pop(); // Close the bottom sheet
                    },
                    child: Container(
                      height: height / 20,
                      width: width / 2.5,
                      decoration: BoxDecoration(
                        border: Border.all(color: kPrimaryColor, width: 2),
                        color: kPrimaryColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                          child: Text(
                        "Send Interest",
                        style: AppTextstyle.whitesmallmid,
                      )),
                    ),
                  ),

                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget _buildInactiveMembershipScreen(double height, double width) {
  return Center(
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.1),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            Appimages.meshgradient, // Replace with actual image path
            height: height / 4,
          ),
          const SizedBox(height: 20),
          Text(
            'Access Denied',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            'Your membership plan is inactive. Please upgrade to view this profile.',
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          CustomButton(
            text: "Upgrade Membership",
            onTap: () {
              Get.to(() => MySubcriptionScreenView());
            },
            height: height / 15,
            width: width / 2,
            textStyle: AppTextstyle.whitemid,
          ),
        ],
      ),
    ),
  );
}
