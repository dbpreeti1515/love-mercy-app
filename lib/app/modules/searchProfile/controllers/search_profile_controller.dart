import 'package:get/get.dart';
import 'package:swipe_cards/swipe_cards.dart';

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

class SearchProfileController extends GetxController {
  late MatchEngine matchEngine;
  RxList<SwipeItem> swipeItems = <SwipeItem>[].obs; // List of SwipeItems
  RxInt currentIndex = 0.obs; // Current profile index
  RxList<Profile> profiles = <Profile>[].obs; // Profiles list

  @override
  void onInit() {
    super.onInit();
    loadProfiles(); // Load profiles
    initializeSwipeItems(); // Initialize swipe cards
  }

  void loadProfiles() {
    profiles.addAll([
      Profile(
        name: "Fatima Rahman",
        age: 24,
        details: "5'2\", Sayed, Islamabad, Pakistan",
        image: "assets/female1.jpg", // Replace with actual image path
      ),
      Profile(
        name: "Ayesha Malik",
        age: 25,
        details: "5'5\", Sheikh, Peshawar, Pakistan",
        image: "assets/female2.jpg", // Replace with actual image path
      ),
      // Add more profiles
    ]);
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
    currentIndex.value = index;
  }

  void onSearch(String query) {
    // Implement search logic if needed
  }
}
