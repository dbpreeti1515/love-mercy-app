import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/femaleVideoCall/videocall.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

import '../../utils/AppColour.dart'; // Replace with actual import path for your VideoConferencePage.

class FamilyMeeting extends StatefulWidget {
  const FamilyMeeting({super.key});

  @override
  State<FamilyMeeting> createState() => _FamilyMeetingState();
}

class _FamilyMeetingState extends State<FamilyMeeting> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _meetingCodeController = TextEditingController();

  void _joinMeeting() {
    final name = _nameController.text.trim();
    final meetingCode = _meetingCodeController.text.trim();

    if (name.isNotEmpty && meetingCode.isNotEmpty) {
      // Navigate to VideoConferencePage as a guest
      Get.to(() => VideoConferencePage(conferenceID: meetingCode, username: name));
    } else {
      // Show a snackbar or error message if fields are empty
      Get.snackbar("Error", "Please enter your name and meeting code",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("Join Family Meeting", style: TextStyle(color: Colors.white)),
        backgroundColor: kPrimaryColor,
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back_ios,color: Colors.white,)),
      ),
      body: Padding(
        padding: EdgeInsets.all(w / 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Enter Your Name and Meeting Code",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: h / 30),
            CustomTextFormField(
              controller: _nameController,
            hintText: "Your Name",
            ),
            SizedBox(height: h / 40),
            CustomTextFormField(
              hintText: "Meeting Code",
              controller: _meetingCodeController,

            ),
            SizedBox(height: h / 20),
            CustomButton(text: "Join Meeting", onTap:
              _joinMeeting
            , height: h/20, width: w/2, textStyle: AppTextstyle.whitemid),


          ],
        ),
      ),
    );
  }
}
