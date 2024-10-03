import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';

import '../../waliCall/needaWali.dart';

class ImammProfileDetailScreenView extends GetView<ImammProfileDetailScreenController> {
  const ImammProfileDetailScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height / 20),
              // Profile Header
              Row(
                children: [
                  CircleAvatar(
                    radius: height * 0.05,
                    backgroundImage: AssetImage(Appimages.ImammProfile), // Replace with actual image path
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Imam Ahmed Ali',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'London, UK',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Details Section
              _buildDetailRow('Years as an Imam', '10 years'),
              _buildDetailRow('Accreditation', 'Al-Azhar University'),
              _buildDetailRow('Languages Spoken', 'English, Arabic, Urdu'),
              _buildDetailRow('Speciality Services', 'Premarital Counseling, Conflict Resolution'),

              const SizedBox(height: 20),
              const Divider(color: Colors.orange, thickness: 1),
              const SizedBox(height: 10),

              // Services Offered Title
              const Text(
                'Services Offered:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              // Service Cards
              _buildServiceCard(
                title: 'Need a Wali',
                description:
                'Assistance with Wali services for marriage proposals and discussions.',
                buttonText: 'Request Now',
                onPressed: () {
                  Get.to(() => waliRequest(requestType: 'Wali'));  // Pass "wali" as the request type
                },
              ),
              const SizedBox(height: 10),
              InkWell(onTap: (){
                Get.to(() => waliRequest(requestType: 'Premarital'));  // Pass "premarital" as the request type
                },
                child: _buildServiceCardWithMultipleButtons(
                  title: 'Premarital Consultation',
                  description:
                  'Guidance sessions for couples preparing for marriage.',
                  buttonText: '30 Minutes - \$30',
                  secondButtonText: '50 Minutes - \$50',
                  onFirstButtonPressed: () {
                    // Handle consultation booking for 30 minutes
                  },
                  onSecondButtonPressed: () {
                    // Handle consultation booking for 50 minutes
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget for the detail rows
  Widget _buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // Aligns items at the top
        children: [
          // Title
          Expanded(
            flex: 2, // Flex for the title to take less space
            child: Text(
              '$title :',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              maxLines: 2, // Ensure the title can wrap if necessary
              overflow: TextOverflow.visible,
            ),
          ),
          const SizedBox(width: 10),
          // Value
          Expanded(
            flex: 3, // Flex for the value to take more space
            child: Text(
              value,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
              maxLines: null, // Allow the value to expand and wrap
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }

  // Widget for the single button service card
  Widget _buildServiceCard({
    required String title,
    required String description,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.purple, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 15),
            // Single Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                side: const BorderSide(color: Colors.purple),
              ),
              onPressed: onPressed,
              child: Text(
                buttonText,
                style: const TextStyle(color: Colors.purple),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget for the service card with multiple buttons
  Widget _buildServiceCardWithMultipleButtons({
    required String title,
    required String description,
    required String buttonText,
    required String secondButtonText,
    required VoidCallback onFirstButtonPressed,
    required VoidCallback onSecondButtonPressed,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.purple, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 15),
            // Multiple Buttons
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: const BorderSide(color: Colors.purple),
                  ),
                  onPressed: onFirstButtonPressed,
                  child: Text(
                    buttonText,
                    style: const TextStyle(color: Colors.purple),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: const BorderSide(color: Colors.purple),
                  ),
                  onPressed: onSecondButtonPressed,
                  child: Text(
                    secondButtonText,
                    style: const TextStyle(color: Colors.purple),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ImammProfileDetailScreenController extends GetxController {}
