import 'package:flutter/material.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:swipe_cards/swipe_cards.dart'; // For swipeable cards
import '../../../match_preference_screen.dart';
import '../../utils/appColour.dart';
import '../../utils/appStyle.dart'; // Replace this with your actual style file

class Profile {
  String name;
  int age;
  String details;
  String image;

  Profile({
    required this.name,
    required this.age,
    required this.details,
    required this.image,
  });
}

class SearchProfileVieww extends StatefulWidget {
  const SearchProfileVieww({super.key});

  @override
  _SearchProfileViewwState createState() => _SearchProfileViewwState();
}

class _SearchProfileViewwState extends State<SearchProfileVieww> {
  late MatchEngine matchEngine;
  List<SwipeItem> swipeItems = []; // List of SwipeItems
  int currentIndex = 0; // Current profile index
  List<Profile> profiles = []; // Profiles list
  void resetSwipeItems() {
    // Reinitialize swipeItems to loop profiles
    initializeSwipeItems();
    setState(() {
      matchEngine = MatchEngine(swipeItems: swipeItems); // Reset match engine
    });
  }
  @override
  void initState() {
    super.initState();
    loadProfiles(); // Load profiles
    initializeSwipeItems(); // Initialize swipe cards
  }

  void loadProfiles() {
    profiles = [
      Profile(
        name: "Fatima Rahman",
        age: 24,
        details: "5'2\", Sayed, Islamabad, Pakistan",
        image: Appimages.FemaleBadge, // Replace with actual image path
      ),
      Profile(
        name: "Ayesha Malik",
        age: 25,
        details: "5'5\", Sheikh, Peshawar, Pakistan",
        image: Appimages.FemaleBadge, // Replace with actual image path
      ),
      Profile(
        name: "Sabnam Mallick ",
        age: 25,
        details: "5'5\", Sheikh, Peshawar, Pakistan",
        image: Appimages.FemaleBadge, // Replace with actual image path
      ),
      Profile(
        name: "Arshi khan ",
        age: 25,
        details: "5'5\", Sheikh, Peshawar, Pakistan",
        image: Appimages.FemaleBadge, // Replace with actual image path
      ),
      Profile(
        name: "Ayesha Malik",
        age: 25,
        details: "5'5\", Sheikh, Peshawar, Pakistan",
        image: Appimages.FemaleBadge, // Replace with actual image path
      ),
      // Add more profiles
    ];
  }

  void initializeSwipeItems() {
    swipeItems.clear();
    for (var profile in profiles) {
      swipeItems.add(
        SwipeItem(
          content: profile,
          likeAction: () {
            // Handle like action
            print("Liked ${profile.name}");
          },
          nopeAction: () {
            // Handle nope action
            print("Passed ${profile.name}");
          },
        ),
      );
    }
    matchEngine = MatchEngine(swipeItems: swipeItems);
  }

  void updateCurrentIndex(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  void onSearch(String query) {
    // Implement search logic if needed
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(toolbarHeight: height/10,
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        title: InkWell(onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>MatchPreferencesScreen()));
        },
          child: Container(
              padding: EdgeInsets.only(left: height/90,right: height/90),
            height: height / 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Row(
              children: [
                Icon(Icons.search,color: Colors.white,),
                SizedBox(width: width/90,),
                Text("Search...",style: AppTextstyle.whitesmallmid,),
              ],
            )
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Swipe Cards with MatchEngine
          Expanded(
            child: SwipeCards(
              matchEngine: matchEngine,
              itemBuilder: (BuildContext context, int index) {
                // Build your profile card using SwipeItem content
                return _buildProfileCard(height, width, profiles[index]);
              },
              onStackFinished: () {
                resetSwipeItems();
                // ScaffoldMessenger.of(context).showSnackBar(
                //   const SnackBar(content: Text("You've reached the end of the stack.")


              },
              itemChanged: (SwipeItem item, int index) {
                updateCurrentIndex(index); // Update the current profile index
              },
              upSwipeAllowed: false, // Disable up swipe
              fillSpace: true,
            ),
          ),

          // Pass and Interested Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Pass Button
              Column(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.all(15),
                      shadowColor: Colors.transparent,
                    ),
                    onPressed: () {
                      matchEngine.currentItem?.nope();
                    },
                    child: CircleAvatar(backgroundColor: Colors.white,radius: 30,
                      child:  Icon(
                        Icons.close,
                        color: Colors.red,
                        size: 30,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Pass',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(width: 40),
              // Interested Button
              Column(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.all(15),
                      shadowColor: Colors.transparent,
                    ),
                    onPressed: () {
                      matchEngine.currentItem?.like();
                    },
                    child:  CircleAvatar(backgroundColor: Colors.white,radius: 30,
                      child: Icon(
                        Icons.favorite,
                        color: Colors.purple,
                        size: 30,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Interested',
                    style: TextStyle(color: Colors.purple, fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Profile Card Widget
  Widget _buildProfileCard(double height, double width, Profile profile) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2), // Adjust shadow color and opacity for a subtle look
              spreadRadius: 1, // Slight spread to make the shadow soft
              blurRadius: 20, // Larger blur for soft edges
              offset: Offset(0, 15), // Shadow positioned below the card
            ),
          ],
        ),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0, // Set elevation to 0 since shadow is added via BoxDecoration
          child: Stack(
            children: [
              // Profile Image
              ClipRRect(
                borderRadius: BorderRadius.circular(20), // Match card border radius
                child: Image.asset(
                  profile.image, // Dynamic profile image
                  height: height / 2.0,
                  width: width / 1.2,
                  fit: BoxFit.cover, // Ensures the image fits the container
                ),
              ),
              // Black gradient overlay
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20), // Match card border radius
                    gradient: LinearGradient(
                      colors: [
                        kPrimaryColor.withOpacity(0.008), // Transparent at the top
                        kPrimaryColor.withOpacity(0.08), // Lighter near the middle
                        kPrimaryColor.withOpacity(0.5), // Darker at the bottom
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0.0, 0.6, 1.0],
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and age
                      Text(
                        '${profile.name}, ${profile.age} yrs',
                        style: AppTextstyle.whitemidlarge, // Custom text style
                      ),
                      const SizedBox(height: 5),
                      // Profile details
                      Text(
                        profile.details, // Dynamic profile details
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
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
