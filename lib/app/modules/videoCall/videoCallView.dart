import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/videoCall/videoCallController.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';

class VideoCallView extends GetView<videoCallController> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Main Participant (Large view)
          Container(
            width: w,
            height: h,
            child: Image.asset(
              Appimages.vcall, // Placeholder for the main user's video
              fit: BoxFit.cover,
            ),
          ),

          // Top: Encrypted and more options (icons)
          Positioned(
            top: 40,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '🔒 End-to-end encrypted',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                SizedBox(width: 20),
                Icon(Icons.add_circle_outline_sharp, color: Colors.white),
              ],
            ),
          ),

          // Bottom: Other Participants (small thumbnails)
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Distribute thumbnails evenly
              children: [
                Expanded(
                  child: _buildParticipantThumbnail(
                    Appimages.vcall1,
                    true, // Muted state
                  ),
                ),
                Expanded(
                  child: _buildParticipantThumbnail(
                    Appimages.vcall2,
                    false, // Not muted
                  ),
                ),
                Expanded(
                  child: _buildParticipantThumbnail(
                    Appimages.vcall3,
                    true, // Muted state
                  ),
                ),
                Expanded(
                  child: _buildParticipantThumbnail(
                    Appimages.vcall4,
                    false, // Not muted
                  ),
                ),
              ],
            ),
          ),

          // Bottom: Call Control Buttons
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCallControlButton(Icons.volume_up, Colors.white,() {

                },),
                _buildCallControlButton(Icons.mic_off, Colors.grey,() {

                },),
                _buildCallControlButton(Icons.videocam_off, Colors.grey,() {

                },),
                _buildCallControlButton(Icons.call_end, Colors.red,() {
                  Get.back();
                },),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget for call control buttons
  Widget _buildCallControlButton(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap, // Trigger the provided callback function when tapped
      child: CircleAvatar(
        radius: 30,
        backgroundColor: Colors.black.withOpacity(0.8), // Semi-transparent background
        child: Icon(icon, color: color, size: 30),
      ),
    );
  }
  // Widget for participant thumbnail (small video views)
  Widget _buildParticipantThumbnail(String imageUrl, bool isMuted) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Stack(
        children: [
          // Participant's video thumbnail with a semi-transparent background
          Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.8), // Semi-transparent background
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                imageUrl,
                width: 85,
                height: 85,
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Mute icon
          if (isMuted)
            Positioned(
              bottom: 5,
              right: 5,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: Colors.red,
                child: Icon(Icons.mic_off, size: 14, color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}
