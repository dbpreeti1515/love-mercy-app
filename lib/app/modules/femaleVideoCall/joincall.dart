import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/femaleVideoCall/videocall.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

class JoinConferencePage extends StatefulWidget {
  final String username;
  final String userid;

  JoinConferencePage({required this.username, required this.userid});

  @override
  _JoinConferencePageState createState() => _JoinConferencePageState();
}

class _JoinConferencePageState extends State<JoinConferencePage> {
  final TextEditingController _conferenceIDController = TextEditingController();

  void _joinConference() {
    final conferenceID = _conferenceIDController.text.trim();
    if (conferenceID.isNotEmpty) {
      // Pass username and userid to VideoConferencePage
      Get.to(() => VideoConferencePage(
        conferenceID: conferenceID,
        userid: widget.userid,
        username: widget.username,
      ));
    } else {
      // Show a snackbar or error message if the ID is empty
      Get.snackbar("Error", "Please enter a valid conference ID",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("Join Conference", style: AppTextstyle.whitemid),
        backgroundColor: Colors.blueAccent, // Set as per your theme
      ),
      body: Padding(
        padding: EdgeInsets.all(w / 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Enter Conference ID to Join",
              style: AppTextstyle.blackmid17,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: h / 30),
            TextField(
              controller: _conferenceIDController,
              decoration: InputDecoration(
                labelText: "Conference ID",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: h / 20),
            ElevatedButton(
              onPressed: _joinConference,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(w / 1.5, h / 15),
                backgroundColor: Colors.blueAccent,
              ),
              child: Text("Join", style: AppTextstyle.whitemid),
            ),
          ],
        ),
      ),
    );
  }
}
