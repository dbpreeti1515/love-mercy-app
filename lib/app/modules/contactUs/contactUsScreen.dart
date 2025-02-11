import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:url_launcher/url_launcher.dart';
import 'contactUsController.dart';

class ContactScreen extends GetView<ContactusController> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: const Text(
          'Contact Us',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Get.back(); // Navigate back
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
        Center(
              child: Text(
                'Get in Touch',
                style: AppTextstyle.primaryMid,
                ),
              ),

            const SizedBox(height: 10),
            const Center(
              child: Text(
                'We value your feedback, inquiries, and suggestions. Our team is here to assist you.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),
            ),
            const SizedBox(height: 30),
            GestureDetector(
              onTap: () {
                // Handle email tap
              },
              child: Container(
                width: w * 0.9,
                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                    colors: [Colors.purple, Colors.pink],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.email, color: Colors.white),
                    SizedBox(width: 15),
                    Text(
                      'Email us',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'support@inloveandmercy.com',
                      style: TextStyle(fontSize: 13,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Social Media',
                    style: TextStyle(
                      color: Colors.purple,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildSocialMediaIcon(
                        onTap: () => _launchURL('https://www.facebook.com/people/In-Love-Mercy/61571498535139/'),

                        icon: Icons.facebook,
                        color: Colors.blue,
                        title: 'Facebook',
                      ),
                      const SizedBox(width: 20),
                      _buildSocialMediaIcon(
                        onTap: (){},
                        icon: Icons.insert_chart,
                        color: Colors.purple,
                        title: 'Instagram',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      Get.snackbar("Error", "Could not launch $url", snackPosition: SnackPosition.BOTTOM);
    }
  }
  Widget _buildSocialMediaIcon({
    required void Function() onTap,
    required IconData icon,
    required Color color,
    required String title,
  }) {
    return Row(
      children: [
        Icon(icon, color: color, size: 30),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(fontSize: 16),
        ),
        onTap != null
            ? GestureDetector(
          onTap: onTap,
          child: const Icon(Icons.arrow_forward_ios, color: Colors.purple),
        )
            : const SizedBox(),
      ],
    );
  }
}
