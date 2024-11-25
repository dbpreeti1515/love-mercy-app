import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:intl/intl.dart';
import '../../requestCallUser/requestUserCallView.dart';
import '../../session Management/sessionManagement.dart';
import '../controllers/user_profile_detail_screen_controller.dart';


class UserProfileDetailScreenView extends GetView<UserProfileDetailScreenController> {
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
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final user = controller.user.value as Map<String, dynamic>;
        int age = 0;
        if (user['dateOfBirth'] != null) {
          if (user['dateOfBirth'] is Timestamp) {
            DateTime birthDate = (user['dateOfBirth'] as Timestamp).toDate();
            age = _calculateAge(birthDate);
          } else if (user['dateOfBirth'] is String) {
            try {
              DateTime birthDate = DateFormat('MM/dd/yyyy').parse(user['dateOfBirth']);
              age = _calculateAge(birthDate);
            } catch (e) {
              print("Error parsing date string: $e");
            }
          }
        }
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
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
              const SizedBox(height: 20),
              _buildSectionTitle('Basic Details'),
              _buildDetailRow(Appimages.femaleicon, user['gender'] ?? 'N/A'),
              _buildDetailRow(Appimages.calendericon, '${age} yrs'),
              _buildDetailRow(Appimages.single, user['maritalStatus'] ?? 'N/A'),
              _buildDetailRow(Appimages.children, '${user['numberOfChildren'] ?? 'N/A'} children'),
              _buildDetailRow(Appimages.eyes, user['eyeColor'] ?? 'N/A'),
              const SizedBox(height: 20),
              _buildSectionTitle('Location'),
              _buildDetailRow(Appimages.residence, 'Country of Residence: ${user['countryOfResidence'] ?? 'N/A'}'),
              const SizedBox(height: 20),
              _buildSectionTitle('Education & Occupation'),
              _buildDetailRow(Appimages.bachlor, user['education'] ?? 'N/A'),
              _buildDetailRow(Appimages.freelance, user['occupation'] ?? 'N/A'),
              const SizedBox(height: 20),
              _buildSectionTitle('Lifestyle'),
              _buildLifestyleChips(height, user),
              const SizedBox(height: 20),
              _buildActionButtons(context, height, width,user['uid']),
            ],
          ),
        );
      }),
    );
  }


  Widget _buildProfileHeader(Map<String, dynamic> user, double width, double height, BuildContext context) {
    // Initialize age variable
    int age = 0;

    // Calculate age based on the format of dateOfBirth
    if (user['dateOfBirth'] != null) {
      if (user['dateOfBirth'] is Timestamp) {
        DateTime birthDate = (user['dateOfBirth'] as Timestamp).toDate();
        age = _calculateAge(birthDate);
      } else if (user['dateOfBirth'] is String) {
        try {
          DateTime birthDate = DateFormat('MM/dd/yyyy').parse(user['dateOfBirth']);
          age = _calculateAge(birthDate);
        } catch (e) {
          print("Error parsing date string: $e");
        }
      }
    }

    // Set profile image based on gender
    String profileImage = (user['gender']?.toLowerCase() == 'male')
        ? Appimages.maleBadge
        : Appimages.FemaleBadge;

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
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
                Text('${user['name'] ?? 'User'}, ${age} yrs', style: AppTextstyle.whitemidlarge),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${user['height'] ?? 'N/A'} ${user['heightUnit'] ?? ''}, ${user['ethnicity'] ?? ''}',
                            style: TextStyle(color: Colors.white, fontSize: 14)),
                        // Text('${user['city'] ?? 'N/A'}, ${user['state'] ?? ''}',
                        //     style: TextStyle(color: Colors.white, fontSize: 14)),
                        Text('${user['countryOfResidence'] ?? 'N/A'}',
                            style: TextStyle(color: Colors.white, fontSize: 14)),
                      ],
                    ),
                    if (user['gender']?.toLowerCase() == 'female')
                      GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => RequestUserCallView(
                              user['uid']
                          )));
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
    if (today.month < birthDate.month || (today.month == birthDate.month && today.day < birthDate.day)) {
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
      "Card Game" : Appimages.card,
      "Long Drive" : Appimages.longdrive,
      "Music" : Appimages.music,
      "Trading" : Appimages.trading,
      "Writing" : Appimages.writting,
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
            style: TextStyle(color: Colors.orange, fontSize: 12, fontWeight: FontWeight.bold),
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
            style: TextStyle(color: Colors.orange, fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }


  Widget _buildChips(double height,  String text) {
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

  Widget _buildActionButtons(BuildContext context, double height, double width,String swipedUserId) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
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
                  _showInterestedBottomSheet(context, height, width, swipedUserId);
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

  Future<void> addToMatches(String swipedUserId, String loggedInUserId, String loggedInUserName, String loggedInUserGender) async {
    try {
      // Retrieve the user's document
      DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(swipedUserId).get();

      // Cast the document data to a Map<String, dynamic> and check if messageRequests exists
      Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
      List<dynamic> messageRequests = userData.containsKey('messageRequests')
          ? userData['messageRequests']
          : [];

      // Check if an interest request from this user already exists
      bool alreadySent = messageRequests.any((request) => request['senderId'] == loggedInUserId);

      if (alreadySent) {
        // Display the "Interest Already Sent" message and exit the function
        Get.snackbar(
          "Interest Already Sent",
          "You have already shown interest in this profile. Please wait for approval.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          icon: Icon(Icons.info, color: Colors.white),
        );
        return; // Exit the function to prevent showing the success message
      }

      // Prepare the interest message
      String interestMessage =
          "Alsalamoalikon I am interested to talk to you for marriage inshaAllah. "
          "Please provide dates and times for a video call and make sure you bring your Wali with you in the meeting. - $loggedInUserName";

      // Get current date and time as a formatted string
      String formattedDateTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

      // Add the interest if not already sent
      await FirebaseFirestore.instance.collection('users').doc(swipedUserId).update({
        'matchedBy': FieldValue.arrayUnion([loggedInUserId]),
        'messageRequests': FieldValue.arrayUnion([
          {
            // 'senderId': "asas",
            'senderId': loggedInUserId,
            'senderName': loggedInUserName,
            'senderGender': loggedInUserGender,
            'message': interestMessage,
            'dateTimeSent': formattedDateTime,
            'status': "Pending",
          }
        ])
      });

      // Show success message after sending the interest
      Get.snackbar(
        "Interest Sent",
        "You have shown interest in this profile.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        icon: Icon(Icons.check_circle, color: Colors.white),
      );

      print("Added $loggedInUserId to $swipedUserId's matchedBy list and sent a message request.");

    } on FirebaseException catch (e) {
      // Handle Firebase-specific exceptions
      print("Firebase error adding to matchedBy and sending message request: $e");
      Get.snackbar(
        "Error",
        "Something went wrong while processing your request. Please try again later.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: Icon(Icons.error, color: Colors.white),
      );

    } catch (e) {
      // Handle any other unexpected exceptions
      print("Unexpected error adding to matchedBy and sending message request: $e");
      Get.snackbar(
        "Error",
        "An unexpected error occurred. Please try again later.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: Icon(Icons.error, color: Colors.white),
      );
    }
  }

  void _showInterestedBottomSheet(BuildContext context, double height, double width,String swipedUserId) {
    final controller = Get.find<UserProfileDetailScreenController>();
    print([controller.loggedInUserGender,controller.loggedInUserName,controller.loggedInUserId]);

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
                style: AppTextstyle.primaryMid.copyWith(fontWeight: FontWeight.bold),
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
                          "Alsalamoalikon I am interested to talk to you for marriage inshaAllah. Please provide dates and times for a video call and make sure you bring your Wali with you in the meeting.",
                          style: AppTextstyle.blacksmallnormal,
                          textAlign: TextAlign.justify,
                        ),
                        const SizedBox(height: 10),
                        Obx(() => Text(
                          "- ${controller.loggedInUserName.value}",
                          style: AppTextstyle.blacksmallnormal.copyWith(fontStyle: FontStyle.italic),
                        )),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: -15,
                    right: -10,
                    child: CircleAvatar(radius: 20,
                      backgroundImage:  AssetImage(
                        controller.loggedInUserGender.value == 'Male'
                            ? Appimages.maleBadge  // Male avatar if gender is male
                            : Appimages.FemaleBadge, // Female avatar if gender is female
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
                  InkWell(onTap: (){
                    Navigator.of(context).pop();
                  },
                    child: Container(
                      height: height/20,
                      width: width/3.2,
                      decoration: BoxDecoration(
                        border: Border.all(color: kPrimaryColor,width: 2),
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(15),

                      ),
                      child: Center(child: Text("Cancel",style:   AppTextstyle.primaryMid,)),
                    ),
                  ),
                  // CustomButton(
                  //   textStyle: AppTextstyle.whitemid,
                  //   text: "Cancel",
                  //   onTap: () {
                  //   },
                  //   width: width / 3.2,
                  //   height: height / 20,
                  // ),
                  CustomButton(
                    textStyle: AppTextstyle.whitemid,
                    text: "Send Interest",
                    onTap: () async {
                      await addToMatches(swipedUserId,controller.loggedInUserId.value,
                        controller.loggedInUserName.value,
                        controller.loggedInUserGender.value,);
                      Navigator.of(context).pop();  // Close the bottom sheet
                      // Get.snackbar(
                      //   "Interest Sent",
                      //   "You have shown interest in this profile.",
                      //   snackPosition: SnackPosition.BOTTOM,
                      //   backgroundColor: Colors.green,
                      //   colorText: Colors.white,  // Set text color to white
                      //   borderRadius: 8,
                      //   margin: EdgeInsets.all(10),
                      //   icon: Icon(Icons.check_circle, color: Colors.white),
                      //   titleText: const Text(
                      //     "Success",
                      //     style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      //   ),
                      //   messageText: const Text(
                      //     "You have shown interest in this profile.",
                      //     style: TextStyle(color: Colors.white),
                      //   ),
                      // );

                    },
                    width: width / 3.2,
                    height: height / 20,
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
