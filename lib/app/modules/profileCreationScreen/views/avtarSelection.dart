import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../navbar.dart';
import '../../../utils/AppColour.dart';
import '../../../utils/AppWidgets.dart';
import '../../../utils/appStyle.dart';

class Avtarselection extends StatefulWidget {
  final String userGender; // Pass 'male' or 'female' to this widget

  const Avtarselection({super.key, required this.userGender});

  @override
  State<Avtarselection> createState() => _AvtarselectionState();
}

class _AvtarselectionState extends State<Avtarselection> {
  List<String> avatarUrls = []; // List to store fetched avatar URLs
  String? selectedAvatar; // To store the selected avatar URL
  bool isLoading = true; // To show a loading indicator while fetching data

  @override
  void initState() {
    super.initState();
    fetchAvatars(); // Fetch avatars on widget load
  }

  Future<void> fetchAvatars() async {
    try {
      // Determine folder path based on user gender
      String folderPath = widget.userGender.toLowerCase() == 'male'
          ? '/UserAvtar/maleAvtar'
          : '/UserAvtar/femaleAvtar';

      // Fetch the list of files in the folder
      final ListResult result =
      await FirebaseStorage.instance.ref(folderPath).listAll();

      // Get download URLs for all files
      List<String> urls = await Future.wait(
        result.items.map((ref) => ref.getDownloadURL()).toList(),
      );

      // Update state with the fetched URLs
      setState(() {
        avatarUrls = urls;
        isLoading = false;
      });
    } catch (e) {
      // Handle errors (e.g., folder not found or network issues)
      print('Error fetching avatars: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> saveAvatar() async {
    if (selectedAvatar == null) {
      Get.snackbar("Error", "Please select an avatar first!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
      return;
    }

    try {
      // Get the logged-in user's ID
      String? userId = FirebaseAuth.instance.currentUser?.uid;

      if (userId == null) {
        Get.snackbar("Error", "User not logged in!",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white);
        return;
      }

      // Update Firestore with the selected avatar
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        "userAvtarUrl": selectedAvatar,
      });

      Get.snackbar("Success", "Avatar updated successfully!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white);

      // Navigate to the next screen
      Get.toNamed("/verify-youridentity-screen");

      // Get.offAll(() => CustomNavigationBar());// Change this to your home screen route

    } catch (e) {
      Get.snackbar("Error", "Failed to update avatar: $e",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Calculate dynamic size for avatars (e.g., 25% of screen width)
    final avatarSize = screenWidth * 0.25;

    return Scaffold(
      appBar: AppBar(
        title: AppTextRoboto(
          text: 'Select Avatar',
          style: AppTextstyle.whitemid,
        ),
        backgroundColor: kPrimaryColor,
        centerTitle: false,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator()) // Show loader
          : avatarUrls.isEmpty
          ? const Center(
        child: Text(
          'No avatars found!',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      )
          : Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // Show three avatars per row
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: avatarUrls.length,
                itemBuilder: (context, index) {
                  String avatarUrl = avatarUrls[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedAvatar = avatarUrl; // Select the avatar
                      });
                    },
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: selectedAvatar == avatarUrl
                                  ? kPrimaryColor
                                  : Colors.transparent,
                              width: 3,
                            ),
                          ),
                          child: ClipOval(
                            child: Image.network(
                              avatarUrl,
                              height: avatarSize, // Dynamic height
                              width: avatarSize, // Dynamic width
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child,
                                  loadingProgress) {
                                if (loadingProgress == null) {
                                  return child;
                                }
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              },
                              errorBuilder: (context, error,
                                  stackTrace) =>
                              const Icon(Icons.error, size: 50),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          if (selectedAvatar != null)
            CustomButton(
              text: "Confirm",
              onTap: saveAvatar,
              height: 50,
              width: screenWidth / 3.5,
              textStyle: AppTextstyle.whitemid,
            ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
