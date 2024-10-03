import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:intl/intl.dart';

class ImammNotificationScreen extends GetView<ImmamNotificationController> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor, // kPrimaryColor equivalent
        title: Padding(
          padding: EdgeInsets.only(left: w / 20),
          child: Text(
            "Notifications",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildNotificationItem(
              icon: Icons.person_outline,
              title: 'You updated your profile picture',
              timestamp: 'Yesterday, 11:00am',
            ),
            Divider(),
            _buildNotificationItem(
              icon: Icons.lock_outline,
              title: 'You updated your password',
              timestamp: '02 June 2024, 11:30am',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationItem({
    required IconData icon,
    required String title,
    required String timestamp,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 30,
          color: Colors.black,
        ),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 4),
              Text(
                timestamp,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ImmamNotificationController extends GetxController {}
