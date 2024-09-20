import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:card_swiper/card_swiper.dart'; // Importing the card_swiper package
import 'package:inloveandmercy/app/utils/appImages.dart'; // Replace this with your image path

class MySubcriptionScreenView extends GetView<MySubcriptionScreenController> {
  const MySubcriptionScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Subscriptions'),
        centerTitle: true,
        backgroundColor: Colors.purple, // Matches the top bar color in the image
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Premium Logo
              Center(
                child: Image.asset(
                  Appimages.meshgradient, // Replace with actual image path
                  height: height * 0.15, // Adjust image size based on screen height
                ),
              ),
              const SizedBox(height: 20),

              // Upgrade to Premium Text
              const Text(
                'Upgrade to Premium',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              const SizedBox(height: 5),

              // Description Text
              const Text(
                'Unlock exclusive features and enhance your experience!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 30),

              // Swiper implementation with smooth transition and showing more of the back cards
              SizedBox(
                height: height * 0.6, // Adjust the height as needed
                child: Swiper(
                  itemCount: 3, // Total number of plans
                  itemWidth: width * 0.85, // Adjust width to show more of the back card
                  layout: SwiperLayout.STACK, // Stacks the cards with a layered effect
                  scale: 10, // Slightly reduce the size of the back cards
                  loop: true, // Enable looping of cards when reaching the last one
                  scrollDirection: Axis.horizontal, // Horizontal scroll
                  control: SwiperControl(), // Optional: Add swipe controls
                  pagination: SwiperPagination(), // Pagination dots at the bottom
                  viewportFraction: 0.75, // Show the next card slightly
                  itemBuilder: (BuildContext context, int index) {
                    // Define subscription plans
                    final plans = [
                      _buildPlanCard(
                        height: height,
                        width: width,
                        planName: 'Basic Plan',
                        price: '\$15.00',
                        duration: '3 MONTHS',
                        gradientColors: [Color(0xFFFFE0E0), Color(0xFFFFA8A8)], // Front card gradient
                        features: [
                          'Send unlimited messages',
                          'View up to 75 profiles',
                          'Standard match preferences',
                          'Video call your matches',
                        ],
                      ),
                      _buildPlanCard(
                        height: height,
                        width: width,
                        planName: 'Premium Plan',
                        price: '\$30.00',
                        duration: '6 MONTHS',
                        gradientColors: [Color(0xFFFFD0D0), Color(0xFFFF90A8)], // Slightly different gradient for the second card
                        features: [
                          'Unlimited messages & profiles',
                          'Advanced match preferences',
                          'Boost profile visibility',
                          'Exclusive badges & features',
                        ],
                      ),
                      _buildPlanCard(
                        height: height,
                        width: width,
                        planName: 'Elite Plan',
                        price: '\$50.00',
                        duration: '12 MONTHS',
                        gradientColors: [Color(0xFFFFC0C0), Color(0xFFFF80A8)], // Different gradient for the third card
                        features: [
                          'All premium features',
                          'Exclusive profile boosts',
                          'Priority customer support',
                          'Unlimited everything',
                        ],
                      ),
                    ];

                    return plans[index]; // Return the corresponding plan card
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Widget to build the subscription plan card
  Widget _buildPlanCard({
    required double height,
    required double width,
    required String planName,
    required String price,
    required String duration,
    required List<Color> gradientColors, // Accept gradient colors for dynamic card design
    required List<String> features,
  }) {
    return Container(
      width: width * 0.85, // Adjust the card width
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: gradientColors, // Dynamic gradient colors
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 5,
            blurRadius: 7,
            offset: const Offset(0, 3), // Shadow position
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Plan Name
          Text(
            planName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.purple,
            ),
          ),
          const SizedBox(height: 10),

          // Price and Duration
          Text(
            price,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          Text(
            duration,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 10),

          // Features List
          Column(
            children: features.map((feature) {
              return Row(
                children: [
                  const Icon(
                    Icons.circle,
                    size: 8,
                    color: Colors.purple,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      feature,
                      style: const TextStyle(fontSize: 14, color: Colors.black),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
          const SizedBox(height: 20),

          // Subscribe Button
          ElevatedButton(
            onPressed: () {
              // Add subscription logic here
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text(
              'Subscribe Now',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class MySubcriptionScreenController extends GetxController {}
