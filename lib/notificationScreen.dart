import 'package:flutter/material.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

class NotificationScreen extends StatefulWidget {
  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        title: Text(
          'Notifications',
          style: TextStyle(
              color: Colors.black, fontSize: 18, fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: w * 0.05, vertical: h * 0.02),
        children: [
          _buildNotificationCardWithActions(
            context,
            richTitle: RichText(
              text: TextSpan(
                text: 'Fatima Rehman ',
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14),
                children: [
                  TextSpan(
                    text: 'has accepted your call request on ',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.normal,
                      fontSize: 14,
                    ),
                  ),
                  TextSpan(
                    text: '2 July 2024 at 10:00 AM EST',
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14),
                  ),
                ],
              ),
            ),
            time: 'Today, 08:00am',
            actions: ['Reschedule', 'Cancel'],
            actionIcons: [Icons.schedule_outlined, Icons.cancel],
          ),
          SizedBox(height: h * 0.02),
          _buildNotificationCardWithActions(
            context,
            richTitle: RichText(
              text: TextSpan(
                text: 'You have a call request from ',
                style: TextStyle(
                    color: Colors.black, fontSize: 14),
                children: [
                  TextSpan(
                    text: 'Aisha Malik ',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  TextSpan(
                    text: 'on ',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                  TextSpan(
                    text: '1 July 2024 at 03:00 PM EST',
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14),
                  ),
                ],
              ),
            ),
            time: 'Yesterday, 11:00am',
            actions: ['Accept', 'Reschedule', 'Decline'],
            actionIcons: [Icons.check_circle, Icons.schedule, Icons.cancel],
          ),
          SizedBox(height: h * 0.02),
          _buildTextNotificationCard(
            context,
            title: 'Zainab Ahmed responded on your interest:',
            message:
            '“JAK for your interest. Unfortunately, I don\'t feel we are a match. May Allah guide you to your best partner, Insha’Allah.”',
            time: 'Yesterday, 11:00am',
            icon: Icons.favorite_border,
          ),
          SizedBox(height: h * 0.02),
          _buildSimpleNotificationCard(
            context,
            title: 'You updated your profile picture',
            time: 'Yesterday, 11:00am',
            icon: Icons.person_outline,
          ),
          SizedBox(height: h * 0.02),
          _buildSimpleNotificationCard(
            context,
            title: 'You updated your password',
            time: '02 June 2024, 11:30am',
            icon: Icons.lock_outline_rounded,
          ),
        ],
      ),
    );
  }

  // Method to build notification card with actions
  Widget _buildNotificationCardWithActions(
      BuildContext context, {
        required RichText richTitle,
        required String time,
        required List<String> actions,
        required List<IconData> actionIcons,
      }) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.call_outlined, color: Colors.black, size: 28),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  richTitle, // RichText for the title
                  SizedBox(height: h * 0.01), // Space between the title and actions
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start, // Align to start (left)
                    children: actions.asMap().entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 15),
                        child: GestureDetector(
                          onTap: () {
                            // Add your logic for each action
                          },
                          child: Row(
                            children: [
                              Icon(
                                actionIcons[entry.key],
                                size: 18,
                                color: entry.key == 0
                                    ? Colors.green
                                    : entry.key == 1
                                    ? Colors.purple
                                    : Colors.red,
                              ),
                              SizedBox(width: 5),
                              Text(
                                entry.value,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: h * 0.005),
                  Text(
                    time,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
        Divider(thickness: 1),
      ],
    );
  }

  // Method to build text-based notification card
  Widget _buildTextNotificationCard(
      BuildContext context, {
        required String title,
        required String message,
        required String time,
        required IconData icon,
      }) {
    final h = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.black, size: 28),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: h * 0.01),
                  Text(
                    message,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: h * 0.01),
                  Text(
                    time,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
        Divider(thickness: 1),
      ],
    );
  }

  // Method to build simple notification card
  Widget _buildSimpleNotificationCard(
      BuildContext context, {
        required String title,
        required String time,
        required IconData icon,
      }) {
    final h = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.black, size: 28),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: h * 0.005),
                  Text(
                    time,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
        Divider(thickness: 1),
      ],
    );
  }
}
