import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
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
        backgroundColor: kPrimaryColor,
        elevation: 1,
        centerTitle: true,
        title: Text(
          'Notifications',
          style:AppTextstyle.whitemid,
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: h/30,),
            ListView(shrinkWrap: true,
              padding: EdgeInsets.symmetric(horizontal: w * 0.05, vertical: h * 0.02),
              children: [
                _buildNotificationCardWithActions(
                  context,
                  richTitle: RichText(
                    text: TextSpan(
                      text: 'Fatima Rehman ',
                      style: AppTextstyle.blackmid,
                      children: [
                        TextSpan(
                          text: 'has accepted your call request on ',
                          style: AppTextstyle.black17normal
                        ),
                        TextSpan(
                          text: '2 July 2024 at 10:00 AM EST',
                          style:  AppTextstyle.blackmid,
                        ),
                      ],
                    ),
                  ),
                  time: 'Today, 08:00am',
                  actions: ['Reschedule', 'Cancel'],
        
                  actionIcons: [Icons.schedule_outlined, Icons.cancel],
                ),
                SizedBox(height: h /40),
                _buildNotificationCardWithActions(
                  context,
                  richTitle: RichText(
                    text: TextSpan(
                      text: 'You have a call request from ',
                      style: AppTextstyle.black17normal,
                      children: [
                        TextSpan(
                          text: 'Aisha Malik ',
                          style: AppTextstyle.blackmid,
                        ),
                        TextSpan(
                          text: 'on ',
                          style:  AppTextstyle.black17normal,
                        ),
                        TextSpan(
                          text: '1 July 2024 at 03:00 PM EST',
                          style:  AppTextstyle.blackmid)
                      ],
                    ),
                  ),
                  time: 'Yesterday, 11:00am',
                  actions: ['Accept', 'Reschedule', 'Decline'],
                  actionIcons: [Icons.check_circle, Icons.schedule, Icons.cancel],
                ),
                SizedBox(height: h /40),
                _buildTextNotificationCard(
                  context,
                  title: 'Zainab Ahmed responded on your interest:',
                  message: '“JAK for your interest. Unfortunately, I don\'t feel we are a match. May Allah guide you to your best partner, Insha’Allah.”',
                  time: 'Yesterday, 11:00am',
                  imagePath: Appimages.heartFrame, // Pass the file path string, not the SvgPicture widget
                ),
                SizedBox(height: h /40),
                _buildSimpleNotificationCard(
                  context,
                  title: 'You updated your profile picture',
                  time: 'Yesterday, 11:00am',
                  icon: Icons.person_outline,
                ),
                SizedBox(height: h /40),
                _buildSimpleNotificationCard(
                  context,
                  title: 'You updated your password',
                  time: '02 June 2024, 11:30am',
                  icon: Icons.lock_outline_rounded,
                ),
              ],
            ),
          ],
        ),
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
            SvgPicture.asset(Appimages.callIcon,height: 28,),
            // Icon(Icons.call_outlined, color: Colors.black, size: 28),
            SizedBox(width: w/15),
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
                    style: AppTextstyle.greysmall15,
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
        required String imagePath, // Updated from 'Image' to 'imagePath'
      }) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Check if the image is SVG or another image format
            if (imagePath.endsWith('.svg'))
              SvgPicture.asset(
                imagePath,
                height: 28, // Adjust height as needed
                width: 28,  // Adjust width as needed
              )
            else
              Image.asset(
                imagePath,
                height: 28, // Adjust height as needed
                width: 28,  // Adjust width as needed
              ),
            SizedBox(width: w/15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextstyle.blackmid,
                  ),
                  SizedBox(height: h * 0.01),
                  Text(
                    message,
                    style: AppTextstyle.black17normal,
                  ),
                  SizedBox(height: h * 0.01),
                  Text(
                    time,
                    style: AppTextstyle.greysmall15,
                  ),
                ],
              ),
            ),
          ],
        ),
        const Divider(thickness: 1),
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
    final w = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.black, size: 28),
            SizedBox(width: w/15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextstyle.blackmid
                  ),
                  SizedBox(height: h * 0.005),
                  Text(
                    time,
                    style: AppTextstyle.greysmall15,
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
