import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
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
import '../notificationservice/notificationService.dart';
import '../session_Management/sessionManagement.dart';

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
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final NotificationService _notificationService = NotificationService(); // Initialize notification service

  final SessionManager sessionManager = SessionManager();
  bool isLoading = true;
  late Map<String, dynamic> partnerPreferences =
      {}; // Initialize with an empty map
  late String searchQuery = ''; // Declare searchQuery variable

  void resetProfileStack() {
    // Get the partner preferences passed via arguments, if any
    partnerPreferences = Get.arguments ??
        {}; // Defaults to an empty map if no arguments are passed.
    searchQuery = partnerPreferences['searchQuery'] ??
        ''; // Get the search query from partnerPreferences

    // Fetch profiles based on whether partnerPreferences are provided or not
    initializeSwipeItems(); // Reinitialize swipe items with the same profiles
  }

  @override
  void initState() {
    super.initState();
    fetchCurrentUserGender();

    resetProfileStack();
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
        // Fetch user data from Firestore
        final userData = userSnapshot.data() as Map<String, dynamic>;

        // Fetch gender from the user document
        currentUserGender = userData['gender'] ?? '';

        // Fetch passedIds to exclude specific profiles
        List<String> passedIds = List<String>.from(userData['passedIds'] ?? []);
        List<String> LikedIds = List<String>.from(userData['likedProfiles'] ?? []);
        List<String> MatchesIds = List<String>.from(userData['matches'] ?? []);
        print("Passed IDs to exclude: $passedIds");
        print("Liked IDs to exclude: $LikedIds");
        print("Matches IDs to exclude: $MatchesIds");
        print("Current User Gender: $currentUserGender");

        // Pass the excluded passedIds to fetchProfiles function
        await fetchProfiles(passedIds,LikedIds,MatchesIds);
      } else {
        print("User document does not exist");
      }
    } else {
      print("User ID is null");
    }
  }


  Future<void> fetchProfiles(List<String> passedIds, List<String> likedIds, List<String> matchedIds) async {
    String preferredGender = currentUserGender == 'Male' ? 'Female' : 'Male';
    partnerPreferences.remove('userId');
    partnerPreferences.remove('userType');

    try {
      print("Partner Preferences: $partnerPreferences");

      bool hasValidPreferences = partnerPreferences != null &&
          partnerPreferences.isNotEmpty &&
          partnerPreferences is Map;

      List<Profile> profilesFromQueries = [];
      if (searchQuery.isNotEmpty) {
        final profilesBySearch = await fetchProfilesBySearchQuery(searchQuery, preferredGender);
        profilesFromQueries.addAll(profilesBySearch);
        print("Profiles by Search Query: ${profilesBySearch.length}");
      }

      if (!hasValidPreferences) {
        final allProfiles = await fetchAllProfiles(preferredGender, passedIds,);
        profilesFromQueries.addAll(allProfiles);
        print("Fetched all profiles because no preferences were provided.");
      } else {
        if (partnerPreferences['minAge'] != null &&
            partnerPreferences['maxAge'] != null) {
          final double minAge = (partnerPreferences['minAge'] as num).toDouble();
          final double maxAge = (partnerPreferences['maxAge'] as num).toDouble();

          final profilesByAge = await fetchProfilesByAge(minAge, maxAge,preferredGender);
          profilesFromQueries.addAll(profilesByAge);
          print("Profiles by Age Range: ${profilesByAge.length}");
        }



        if (partnerPreferences['minHeight'] != null && partnerPreferences['maxHeight'] != null) {
          final profilesByHeight = await fetchProfilesByHeight(
              partnerPreferences['minHeight'], partnerPreferences['maxHeight'],preferredGender);
          profilesFromQueries.addAll(profilesByHeight);
          print("Profiles by Height Range: ${profilesByHeight.length}");
        }

        if (partnerPreferences['selectedMaritalStatus'] != null && partnerPreferences['selectedMaritalStatus'].isNotEmpty) {
          for (var maritalStatus in partnerPreferences['selectedMaritalStatus']) {
            final profilesByMaritalStatus = await fetchProfilesByMaritalStatus(preferredGender, maritalStatus);
            profilesFromQueries.addAll(profilesByMaritalStatus);
            print("Profiles by Marital Status ($maritalStatus): ${profilesByMaritalStatus.length}");
          }
        }

        if (partnerPreferences['selectedBodyTypes'] != null && partnerPreferences['selectedBodyTypes'].isNotEmpty) {
          final profilesByBodyType = await fetchProfilesByBodyType(preferredGender, partnerPreferences['selectedBodyTypes']);
          profilesFromQueries.addAll(profilesByBodyType);
          print("Profiles by Body Type: ${profilesByBodyType.length}");
        }

        if (partnerPreferences['selectedEyesColor'] != null && partnerPreferences['selectedEyesColor'].isNotEmpty) {
          final profilesByEyeColor = await fetchProfilesByEyeColor(preferredGender, partnerPreferences['selectedEyesColor']);
          profilesFromQueries.addAll(profilesByEyeColor);
          print("Profiles by Eye Color: ${profilesByEyeColor.length}");
        }

        if (partnerPreferences['countryOfResidence'] != null && partnerPreferences['countryOfResidence'].isNotEmpty) {
          final profilesByCountry = await fetchProfilesByCountryOfResidence(preferredGender, partnerPreferences['countryOfResidence']);
          profilesFromQueries.addAll(profilesByCountry);
          print("Profiles by Country of Residence: ${profilesByCountry.length}");
        }

        if (partnerPreferences['occupation'] != null && partnerPreferences['occupation'].isNotEmpty) {
          final profilesByOccupation = await fetchProfilesByOccupation(preferredGender, partnerPreferences['occupation'][0]);
          profilesFromQueries.addAll(profilesByOccupation);
          print("Profiles by Occupation: ${profilesByOccupation.length}");
        }

        if (partnerPreferences['selectedEducationStatus'] != null && partnerPreferences['selectedEducationStatus'].isNotEmpty) {
          for (var education in partnerPreferences['selectedEducationStatus']) {
            final profilesByEducation = await fetchProfilesByEducation(preferredGender, education);
            profilesFromQueries.addAll(profilesByEducation);
            print("Profiles by Education Status ($education): ${profilesByEducation.length}");
          }
        }
      }
      // Clear preferences after fetching profiles
      partnerPreferences.clear();
      print("Partner preferences cleared after search.");

      final uniqueProfiles = <Profile>{};
      for (var profile in profilesFromQueries) {
        if (!passedIds.contains(profile.userID) && !likedIds.contains(profile.userID) && !matchedIds.contains(profile.userID)) {
          uniqueProfiles.add(profile);
        }
      }

      profiles = uniqueProfiles.toList();

      if (profiles.isEmpty) {
        print("No profiles found with the selected preferences.");
      }

      print("Total profiles fetched: ${profiles.length}");

      initializeSwipeItems();
    } catch (e) {
      print("Error fetching profiles: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }


  Future<List<Profile>> fetchAllProfiles(String gender, List<String> passedIds) async {
    try {
      // Get the logged-in user's ID
      String loggedInUserId = FirebaseAuth.instance.currentUser!.uid;

      // Fetch profiles based on gender from the Firestore users collection
      final querySnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('gender', isEqualTo: gender)
          .get();

      // Get the list of blocked users directly from the logged-in user's document
      DocumentSnapshot loggedInUserDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(loggedInUserId)
          .get();

      if (!loggedInUserDoc.exists) {
        throw Exception("Logged-in user not found.");
      }

      // Get the list of blocked users and users who have blocked the logged-in user
      List<dynamic> blockedUsers = loggedInUserDoc['blockedUsers'] ?? [];
      List<dynamic> blockedByUsers = loggedInUserDoc['blockedByUsers'] ?? [];

      // Convert the fetched profiles to a list of Profile objects
      List<Profile> profiles = querySnapshot.docs
          .map((doc) => Profile.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();

      // Filter out profiles that are:
      // 1. In passedIds
      // 2. In blockedUsers list (users blocked by the logged-in user)
      // 3. In blockedByUsers list (users who have blocked the logged-in user)
      profiles = profiles.where((profile) {
        return !passedIds.contains(profile.userID) &&
            !blockedUsers.contains(profile.userID) &&
            !blockedByUsers.contains(profile.userID);
      }).toList();

      return profiles;
    } catch (e) {
      print("Error fetching profiles: $e");
      return [];
    }
  }




  Future<List<Profile>> fetchProfilesByCountryOfResidence(
      String gender, String countryOfResidence) async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('users')
        .where('gender', isEqualTo: gender)
        .where('countryOfResidence', isEqualTo: countryOfResidence)
        .get();

    return querySnapshot.docs
        .map((doc) =>
            Profile.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }

  Future<List<Profile>> fetchProfilesByOccupation(
      String gender, String occupation) async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('users')
        .where('gender', isEqualTo: gender)
        .get(); // No occupation filter at Firebase level

    // Filter locally by checking if the occupation contains any of the keywords
    List<Profile> profiles = querySnapshot.docs
        .map((doc) =>
            Profile.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .where((profile) {
      // If occupation contains any of the partner's occupation keywords
      for (var keyword in occupation.split(' ')) {
        if (profile.occupation.toLowerCase().contains(keyword.toLowerCase())) {
          return true;
        }
      }
      return false;
    }).toList();

    return profiles;
  }

  Future<List<Profile>> fetchProfilesByAge(double minAge, double maxAge,String gender) async {
    final DateTime currentDate = DateTime.now();
    final DateTime minBirthDate = currentDate.subtract(Duration(days: (maxAge * 365).toInt()));
    final DateTime maxBirthDate = currentDate.subtract(Duration(days: (minAge * 365).toInt()));

    print("🔍 Searching Profiles with DOB between: $maxBirthDate - $minBirthDate");

    final querySnapshot = await FirebaseFirestore.instance
        .collection('users')
        .where('gender', isEqualTo: gender) // Ensure opposite gender
        .get();
    List<Profile> filteredProfiles = [];

    for (var doc in querySnapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      if (data.containsKey('dateOfBirth') && data['dateOfBirth'] is String) {
        try {
          DateTime dob = DateFormat("MM/dd/yyyy").parse(data['dateOfBirth']); // Convert string to DateTime
          if (dob.isAfter(minBirthDate) && dob.isBefore(maxBirthDate)) {
            filteredProfiles.add(Profile.fromMap(data, doc.id));
          }
        } catch (e) {
          print("⚠️ Error parsing date for user ${doc.id}: ${data['dateOfBirth']} - $e");
        }
      }
    }

    print("📌 Total profiles found in age range: ${filteredProfiles.length}");
    return filteredProfiles;
  }

  Future<List<Profile>> fetchProfilesByHeight(
      double minHeight, double maxHeight,gender) async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('users')
        .where('gender', isEqualTo: gender) // Ensure opposite gender
        .where('height', isGreaterThanOrEqualTo: minHeight)
        .where('height', isLessThanOrEqualTo: maxHeight)
        .get();

    return querySnapshot.docs
        .map((doc) =>
            Profile.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }

  Future<List<Profile>> fetchProfilesByMaritalStatus(
      String gender, String maritalStatus) async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('users')
        .where('gender', isEqualTo: gender)
        .where('maritalStatus', isEqualTo: maritalStatus)
        .get();

    return querySnapshot.docs
        .map((doc) =>
            Profile.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }

  Future<List<Profile>> fetchProfilesByEducation(
      String gender, String educationStatus) async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('users')
        .where('gender', isEqualTo: gender)
        .where('education', isEqualTo: educationStatus)
        .get();

    return querySnapshot.docs
        .map((doc) =>
            Profile.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }

  Future<List<Profile>> fetchProfilesByBodyType(
      String gender, List<String> bodyTypes) async {
    List<Profile> allProfiles = [];

    // Loop through each selected body type and fetch profiles for each one
    for (var bodyType in bodyTypes) {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('gender', isEqualTo: gender)
          .where('bodyType',
              isEqualTo: bodyType) // Query for each selected body type
          .get();

      // Add the profiles to the list
      allProfiles.addAll(querySnapshot.docs
          .map((doc) =>
              Profile.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList());
    }

    return allProfiles;
  }

  Future<List<Profile>> fetchProfilesByEyeColor(
      String gender, List<String> selectedEyeColors) async {
    List<Profile> allProfiles = [];

    // Loop through each selected eye color and fetch profiles for each one
    for (var eyeColor in selectedEyeColors) {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('gender', isEqualTo: gender)
          .where('eyeColor',
              isEqualTo: eyeColor) // Query for each selected eye color
          .get();

      // Add the profiles to the list
      allProfiles.addAll(querySnapshot.docs
          .map((doc) =>
              Profile.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList());
    }

    return allProfiles;
  }

  Future<List<Profile>> fetchProfilesBySearchQuery(
      String searchQuery, String gender) async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('users')
        .where('gender', isEqualTo: gender) // Ensure opposite gender
        .where('name', isGreaterThanOrEqualTo: searchQuery)
        .where('name', isLessThanOrEqualTo: '$searchQuery\uf8ff')
        .get();
    List<Profile> profiles = querySnapshot.docs
        .map((doc) =>
            Profile.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();

    if (profiles.isEmpty) {
      // If no profiles found by name, try searching in occupation or other fields
      final querySnapshotOccupation = await FirebaseFirestore.instance
          .collection('users')
          .where('gender',
              isEqualTo: gender) // Filter by gender (opposite gender)
          .where('occupation',
              isGreaterThanOrEqualTo: searchQuery) // Search by occupation
          .where('occupation',
              isLessThanOrEqualTo:
                  '$searchQuery\uf8ff') // Range query for occupation matching
          .get();

      profiles = querySnapshotOccupation.docs
          .map((doc) =>
              Profile.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    }

    if (profiles.isEmpty) {
      // If no profiles found by occupation, search by other fields like countryOfResidence
      final querySnapshotCountry = await FirebaseFirestore.instance
          .collection('users')
          .where('gender',
              isEqualTo: gender) // Filter by gender (opposite gender)
          .where('countryOfResidence',
              isGreaterThanOrEqualTo: searchQuery) // Search by country
          .where('countryOfResidence',
              isLessThanOrEqualTo:
                  '$searchQuery\uf8ff') // Range query for country matching
          .get();

      profiles = querySnapshotCountry.docs
          .map((doc) =>
              Profile.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    }

    return profiles;
  }

  // profiles = querySnapshot.docs
  //     .map((doc) => Profile.fromMap(doc.data(), doc.id))
  //     .toList();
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
      await FirebaseFirestore.instance
          .collection('users')
          .doc(viewedUserId)
          .update({
        'recentViews': FieldValue.arrayUnion([
          userId
        ]) // Add the current user to the recent views of the viewed user
      });

      print("Added $userId to recent views of user $viewedUserId.");
    } catch (e) {
      print("Error adding to recent views: $e");
    }
  }

  Future<void> addToMatches(String swipedUserId) async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("Current User ID is null. Cannot add to matches.");
        return;
      }

      // Get current user's data
      DocumentSnapshot currentUserDoc =
      await _firestore.collection('users').doc(userId).get();
      Map<String, dynamic> currentUserData =
          currentUserDoc.data() as Map<String, dynamic>? ?? {};

      String currentUserName = currentUserData['name'] ?? 'Unknown User';

      // Ensure 'likedProfiles' exists for the current user
      if (!currentUserData.containsKey('likedProfiles')) {
        await _firestore.collection('users').doc(userId).set({
          'likedProfiles': []
        }, SetOptions(merge: true));
      }

      // Add swiped user to current user's likedProfiles
      await _firestore.collection('users').doc(userId).update({
        'likedProfiles': FieldValue.arrayUnion([swipedUserId])
      });

      // Get swiped user's data
      DocumentSnapshot swipedUserDoc =
      await _firestore.collection('users').doc(swipedUserId).get();
      Map<String, dynamic> swipedUserData =
          swipedUserDoc.data() as Map<String, dynamic>? ?? {};

      // Get likedBy list or initialize it if it doesn't exist
      List<String> swipedUserLikedBy = List<String>.from(
          swipedUserData['likedBy'] ?? []);

      // If 'likedBy' doesn't exist, create it
      if (!swipedUserData.containsKey('likedBy')) {
        await _firestore.collection('users').doc(swipedUserId).set({
          'likedBy': []
        }, SetOptions(merge: true));
      }

      // Add current user to swiped user's likedBy list
      await _firestore.collection('users').doc(swipedUserId).update({
        'likedBy': FieldValue.arrayUnion([userId])
      });

      // Fetch the updated swiped user data to print 'likedBy' list
      DocumentSnapshot updatedSwipedUserDoc =
      await _firestore.collection('users').doc(swipedUserId).get();
      List<String> updatedLikedByList = List<String>.from(
          updatedSwipedUserDoc['likedBy'] ?? []);

      // Print the updated 'likedBy' list
      print("✅ Updated 'likedBy' list for $swipedUserId: $updatedLikedByList");


      String? playerid = swipedUserData['onesignal_player_id']??"";

      // Send notification when user likes another user's profile
      if (playerid != null && playerid.isNotEmpty) {
        // await _notificationService.sendPushNotification(
        //     deviceToken,
        //     "Someone likes you! 💖",
        //     "$currentUserName liked your profile! Check who it is.");
        await _notificationService.sendOneSignalNotification(
            playerid.toString(),

            "$currentUserName liked your profile! Check who it is.",
            "Someone likes you! 💖",
        "likes");

        print("✅ Like notification sent to $swipedUserId.");
      } else {
        print("❌ No device token found for $swipedUserId. Notification not sent.");
      }

      // Check if the swiped user has already liked the current user
      List<String> swipedUserLikes = List<String>.from(
          swipedUserData['likedProfiles'] ?? []);

      if (swipedUserLikes.contains(userId)) {
        print("✅ It's a Match! Adding to Matches section.");

        // Ensure 'matches' field exists for both users
        if (!currentUserData.containsKey('matches')) {
          await _firestore.collection('users').doc(userId).set({
            'matches': []
          }, SetOptions(merge: true));
        }

        if (!swipedUserData.containsKey('matches')) {
          await _firestore.collection('users').doc(swipedUserId).set({
            'matches': []
          }, SetOptions(merge: true));
        }

        // Add each other to matches list
        await _firestore.collection('users').doc(userId).update({
          'matches': FieldValue.arrayUnion([swipedUserId])
        });

        await _firestore.collection('users').doc(swipedUserId).update({
          'matches': FieldValue.arrayUnion([userId])
        });

        // Send notification for mutual match
        if (playerid != null && playerid.isNotEmpty) {
          // await _notificationService.sendPushNotification(
          //     deviceToken,
          //     "🎉 It's a Match!",
          //     "$currentUserName also likes you! Start a conversation now.");
          await _notificationService.sendOneSignalNotification(
              playerid.toString(),
              "$currentUserName also likes you! Start a conversation now.",
              "🎉 It's a Match!",
              "match");
          print("✅ Match notification sent to $swipedUserId.");
        }
      } else {
        print("❌ No mutual match yet. Waiting for the other user to like.");
      }
    } catch (e) {
      print("❌ Error adding to matches: $e");
    }
  }


  Future<void> addToPassedProfiles(String viewedUserId) async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("Current user ID is null. Cannot add to passes.");
        return;
      }

      // Add the viewed user's ID to the current user's 'passedIds' array
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .update({
        'passedIds': FieldValue.arrayUnion([viewedUserId]),  // Add the passed profile ID
      });

      print("Added $viewedUserId to $userId's passed profiles list.");
    } catch (e) {
      print("Error adding to passed profiles: $e");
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
            addToPassedProfiles(profile.userID);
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
                  Text("Find Your Life Partner...", style: AppTextstyle.whitesmallmid),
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
                        Container(
                          height: height / 1.8,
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
                            _buildActionButton(Icons.close, Colors.red, "Skip",
                                () {
                              matchEngine.currentItem?.nope();
                            }),
                            const SizedBox(width: 40),
                            _buildActionButton(
                                Icons.favorite, Colors.purple, "Send Interest",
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
            padding: EdgeInsets.all(5),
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
                child: profile.image.startsWith('http') || profile.image.startsWith('https')
                    ? Image.network(
                  profile.image,
                  height: height / 2.0,
                  width: width / 1.2,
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
                      Expanded(
                        // Wrap Column in Expanded
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${profile.name}, ${profile.age} yrs',
                              style: AppTextstyle.whitemidlarge,
                              maxLines:
                                  1, // Limit name line to prevent overflow
                              overflow:
                                  TextOverflow.ellipsis, // Handle text overflow
                            ),
                            const SizedBox(height: 5),
                            Text(
                              profile.details,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 14),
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
                          final currentProfile =
                              matchEngine.currentItem?.content as Profile?;
                          if (currentProfile != null) {
                            await navigateToUserProfile(currentProfile);
                          } else {
                            print("Error: No profile selected.");
                          }
                        },
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                          ),
                          child: Center(
                            child: Text(
                              "View Matrimony Profile",
                              style: AppTextstyle.whitesmall,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
