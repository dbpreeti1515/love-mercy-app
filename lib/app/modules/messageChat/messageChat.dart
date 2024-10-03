import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../videoCall/videoCallView.dart';
import 'messageChatController.dart';

class MessageChatScreen extends GetView<messageChatController> {
  MessageChatScreen({Key? key}) : super(key: key);

  final controller = Get.put(messageChatController());
  TextEditingController _messageController = TextEditingController();

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      String message = _messageController.text.trim();

      // Clear the message input field after sending the message
      _messageController.clear();

      // You can handle sending the message logic here, like updating the message list
      print("Message Sent: $message");
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: kPrimaryColor,
        toolbarHeight: h / 10,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(Icons.arrow_back_ios, color: Colors.white),
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(),
            ),
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage:
                  AssetImage(Appimages.FemaleBadge), // User profile image
                ),
              ],
            ),
            SizedBox(width: 10),
            Expanded(
              child: GestureDetector(onTap: (){
                Get.toNamed("/user-profile-detail-screen");
              },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Fatima Rehman",
                      style: AppTextstyle.whitemidlarge,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Text(
                      "24 yrs, Islamabad - Freelancer",
                      style: AppTextstyle.whitesmallnormal,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2, // Allow wrapping onto new line if needed
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.video_call_sharp, color: Colors.white, size: 28),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>VideoCallView()));
            },
          ),
          IconButton(
            icon: Icon(Icons.call, color: Colors.white, size: 28),
            onPressed: () {},
          ),
          Row(
            children: [
              Image(
                image: AssetImage(Appimages.threedots),
                height: 30,
                width: 30,
                color: Colors.white,
              ),
              SizedBox(width: w / 50),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16),
              children: [
                Center(
                  child: Text(
                    "Today",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
                SizedBox(height: 10),
                _buildReceivedMessage(
                  message: "Hi Omar, it's nice to connect with you! 😊😊",
                  time: "09:41",
                ),
                _buildReceivedMessage(
                  message: "It seems we have a lot in common.",
                  time: "09:41",
                ),
                _buildSentMessage(
                  message: "Hi Aisha! Nice to meet you too. How are you? 🌤️",
                  time: "09:41",
                ),
                _buildSentMessage(
                  message:
                  "I'm good, thanks. I see you're from Islamabad. I love that city!",
                  time: "09:41",
                ),
                _buildReceivedMessage(
                  message:
                  "I'm glad you liked it. So, what do you do for a living?",
                  time: "09:41",
                ),
                _buildSentMessage(
                  message:
                  "I work as a financial analyst. It's interesting but challenging at times.",
                  time: "09:41",
                ),
              ],
            ),
          ),
          _buildMessageInputField(context, h, w),
          SizedBox(
            height: h / 90,
          )
        ],
      ),
    );
  }

  // Widget for Received Messages
  Widget _buildReceivedMessage({required String message, required String time}) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.symmetric(vertical: 5),
        constraints: BoxConstraints(maxWidth: 250),
        decoration: BoxDecoration(
          color: Color(0xFFF5F5F5),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
            bottomRight: Radius.circular(15),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              message,
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            SizedBox(height: 5),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  time,
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                SizedBox(width: 5),
                Icon(Icons.done_all, color: Colors.blue, size: 16),
                // Blue double tick
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget for Sent Messages
  Widget _buildSentMessage({required String message, required String time}) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.symmetric(vertical: 5),
        constraints: BoxConstraints(maxWidth: 250),
        decoration: BoxDecoration(
          color: Colors.orange.shade200,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
            bottomLeft: Radius.circular(15),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              message,
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            SizedBox(height: 5),
            Text(
              time,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // Widget for Input Field and Attachment Popup
  Widget _buildMessageInputField(context, h, w) {
    return Container(

      height: h / 18,
      width: w / 1.2,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          SizedBox(
            width: w / 20,
          ),
          Expanded(
            child: TextField(
              minLines: 1,
              maxLines: 6,
              decoration: InputDecoration(
                hintText: "Start typing...",
                border: InputBorder.none,
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.attach_file),
            onPressed: () {
              _showAttachmentOptions(context,h);
            },
          ),
          IconButton(
            icon: Icon(Icons.send),
            onPressed: () {
              _sendMessage();
            },
          ),
        ],
      ),
    );
  }

  // Function to show the attachment options (bottom sheet)
  void _showAttachmentOptions(context,h) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return Container(
          height: h/7, // You can adjust the height as per your need
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(20),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildAttachmentIcon(Icons.camera_alt, "Camera", Colors.green),
              _buildAttachmentIcon(Icons.insert_drive_file, "Document", Colors.red),
              _buildAttachmentIcon(Icons.photo, "Gallery", Colors.blue),
              _buildAttachmentIcon(Icons.audiotrack, "Audio", Colors.yellow),
            ],
          ),
        );
      },
    );
  }

  // Widget to create each attachment option with customizable color
  Widget _buildAttachmentIcon(IconData icon, String label, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          child: CircleAvatar(
            backgroundColor: color,
            radius: 25,
            child: Icon(
              icon,
              color: Colors.white, // You can change the icon color here
            ),
          ),
        ),
        SizedBox(height: 5),
        Text(label, style: AppTextstyle.whitemid),
      ],
    );
  }
}
