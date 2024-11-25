import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_video_conference/zego_uikit_prebuilt_video_conference.dart';
import 'package:uuid/uuid.dart';

class VideoConferencePage extends StatefulWidget {
  final String conferenceID;
  final String? userid;  // Nullable to allow guests
  final String? username;

  const VideoConferencePage({
    Key? key,
    required this.conferenceID,
    this.userid,   // Allow nullable userID for guests
    this.username,
  }) : super(key: key);

  @override
  _VideoConferencePageState createState() => _VideoConferencePageState();
}

class _VideoConferencePageState extends State<VideoConferencePage> {
  late String effectiveUserID;
  late String effectiveUserName;

  @override
  void initState() {
    super.initState();

    // Generate a temporary userID for guests if no userID is provided
    effectiveUserID = widget.userid ?? Uuid().v4();
    effectiveUserName = widget.username ?? "Guest";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ZegoUIKitPrebuiltVideoConference(
          appID: 1154318813, // Your ZEGOCLOUD appID
          appSign: '084c2fe6067946b225f6599beba39088dc906ed4d6923f5942010655bc643162', // Your ZEGOCLOUD appSign
          userID: effectiveUserID,
          userName: effectiveUserName,
          conferenceID: widget.conferenceID,
          config: ZegoUIKitPrebuiltVideoConferenceConfig(),
        ),
      ),
    );
  }
}
