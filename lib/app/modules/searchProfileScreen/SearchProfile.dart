import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:intl/intl.dart';
import 'package:swipe_cards/swipe_cards.dart'; // For swipeable cards
import '../../../match_preference_screen.dart';
import '../../data/Model/Profiles.dart';
import '../../utils/appColour.dart';
import '../../utils/appStyle.dart';
import '../session Management/sessionManagement.dart';
class SearchProfileVieww extends StatefulWidget {
  const SearchProfileVieww({super.key});

  @override
  _SearchProfileViewwState createState() => _SearchProfileViewwState();
}

class _SearchProfileViewwState extends State<SearchProfileVieww> {
  late MatchEngine matchEngine;
  List<SwipeItem> swipeItems = [];
  List<Profile> profiles = [];
  String currentUserGender = '';
  final SessionManager sessionManager = SessionManager();
  bool isLoading = true;
  void resetProfileStack() {
    initializeSwipeItems(); // Reinitialize swipe items with the same profiles
  }

  @override
  void initState() {
    super.initState();
    fetchCurrentUserGender();
  }

  Future<void> fetchCurrentUserGender() async {
    final session = await sessionManager.getUserSession();
    final userId = session['userId'];
    print("Current User ID: $userId");

    if (userId != null) {
      final userSnapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      if (userSnapshot.exists) {
        currentUserGender = userSnapshot.data()?['gender'] ?? '';
        print("Current User Gender: $currentUserGender");
        await fetchProfiles();
      } else {
        print("User document does not exist");
      }
    } else {
      print("User ID is null");
    }
  }

  Future<void> fetchProfiles() async {
    String preferredGender = currentUserGender == 'Male' ? 'Female' : 'Male';

    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('gender', isEqualTo: preferredGender)
          .get();

      print("Fetched ${querySnapshot.docs.length} profiles");

      // Map Firestore data to Profile objects using the fromMap factory constructor
      profiles = querySnapshot.docs
          .map((doc) => Profile.fromMap(doc.data(), doc.id))
          .toList();

      initializeSwipeItems();
    } catch (e) {
      print("Error fetching profiles: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
  Future<void> addToRecentViews(String viewedUserId) async {
    try {
      // Get the current user session
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("User ID is null, cannot add to recent views.");
        return;
      }

      // Update the recentViews array in the viewed user's document
      await FirebaseFirestore.instance.collection('users').doc(viewedUserId).update({
        'recentViews': FieldValue.arrayUnion([userId]) // Add the current user to the recent views of the viewed user
      });

      print("Added $userId to recent views of user $viewedUserId.");
    } catch (e) {
      print("Error adding to recent views: $e");
    }
  }
  Future<void> addToMatches(String swipedUserId) async {
    try {
      // Get the current user session to retrieve the userId
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("Current User ID is null. Cannot add to matches.");
        return;
      }

      // Add current user's ID to the swiped user's `matchedBy` array
      await FirebaseFirestore.instance.collection('users').doc(swipedUserId).update({
        'matchedBy': FieldValue.arrayUnion([userId]) // Add current user's ID to swiped user's matchedBy
      });

      print("Added $userId to $swipedUserId's matchedBy list.");
    } catch (e) {
      print("Error adding to matchedBy: $e");
    }
  }

  void initializeSwipeItems() {
    swipeItems.clear();
    for (var profile in profiles) {
      swipeItems.add(
        SwipeItem(
          content: profile,
          likeAction: () {
            print("Liked ${profile.name}");
            addToMatches(profile.userID);
          },
          nopeAction: () {
            print("Passed ${profile.name}");
          },
        ),
      );
    }
    matchEngine = MatchEngine(swipeItems: swipeItems);
    setState(() {}); // Update UI with swipe items
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          toolbarHeight: height / 10,
          automaticallyImplyLeading: false,
          backgroundColor: kPrimaryColor,
          title: InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => MatchPreferencesScreen()));
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: height / 90),
              height: height / 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.white),
                  SizedBox(width: width / 90),
                  Text("Search...", style: AppTextstyle.whitesmallmid),
                ],
              ),
            ),
          ),
        ),
        body: isLoading
            ? Center(child: CircularProgressIndicator())
            : profiles.isEmpty
                ? Center(child: Text("No profiles found"))
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        Container(height: height/1.8,
                          child: SwipeCards(
                            matchEngine: matchEngine,
                            itemBuilder: (BuildContext context, int index) {
                              return _buildProfileCard(
                                  height, width, profiles[index]);
                            },
                            onStackFinished: () {
                              resetProfileStack(); // Reset stack instead of showing end message
                            },
                            itemChanged: (SwipeItem item, int index) {
                              print("Item changed: ${profiles[index].name}");
                              addToRecentViews(profiles[index].userID);
                            },
                            upSwipeAllowed: false,
                            fillSpace: true,
                          ),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildActionButton(Icons.close, Colors.red, "Pass",
                                () {
                              matchEngine.currentItem?.nope();
                            }),
                            const SizedBox(width: 40),
                            _buildActionButton(
                                Icons.favorite, Colors.purple, "Interested",
                                () {
                              matchEngine.currentItem?.like();
                            }),
                          ],
                        )
                      ]));
  }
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
  Widget _buildActionButton(
      IconData icon, Color color, String label, VoidCallback onPressed) {
    return Column(
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            backgroundColor: Colors.white,
            padding:  EdgeInsets.all(5),
            shadowColor: Colors.transparent,
          ),
          onPressed: onPressed,
          child: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 30,
            child: Icon(icon, color: color, size: 30),
          ),
        ),
        const SizedBox(height: 5),
        Text(label, style: TextStyle(color: color, fontSize: 16)),
      ],
    );
  }

  Widget _buildProfileCard(double height, double width, Profile profile) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 20,
              offset: Offset(0, 15),
            ),
          ],
        ),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  profile.image,
                  height: height / 2.0,
                  width: width / 1.2,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(  // Wrap Column in Expanded
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${profile.name}, ${profile.age} yrs',
                              style: AppTextstyle.whitemidlarge,
                              maxLines: 1, // Limit name line to prevent overflow
                              overflow: TextOverflow.ellipsis, // Handle text overflow
                            ),
                            const SizedBox(height: 5),
                            Text(
                              profile.details,
                              style: const TextStyle(color: Colors.white, fontSize: 14),
                              maxLines: 1, // Limit detail lines
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 10), // Add a small gap
                      InkWell(
                        onTap: () async {
                          // Use the currently displayed profile for navigation
                          final currentProfile = matchEngine.currentItem?.content as Profile?;
                          if (currentProfile != null) {
                            await navigateToUserProfile(currentProfile);
                          } else {
                            print("Error: No profile selected.");
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                          ),
                          child: Center(
                            child: Text(
                              "Visit Profile",
                              style: AppTextstyle.whitesmall,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                  ,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
