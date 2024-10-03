import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../controllers/all_chat_screen_controller.dart';

class AllChatScreenView extends GetView<AllChatScreenController> {
  const AllChatScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    Get.put(AllChatScreenController());

    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: EdgeInsets.only(left: w / 30.0),
          child: Text('Calls', style: AppTextstyle.whitemidlarge),
        ),
        automaticallyImplyLeading: false,
        toolbarHeight: h / 15,
        backgroundColor: kPrimaryColor,
      ),
      body: Column(
        children: [
          Expanded(child: _buildCallLogs()),
        ],
      ),
    );
  }

  // Function to build call logs
  Widget _buildCallLogs() {
    return Obx(
          () => ListView.builder(
        itemCount: controller.callLogs.length,
        itemBuilder: (context, index) {
          final call = controller.callLogs[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(Appimages.FemaleBadge),
            ),
            title: Text(call["name"].toString()),
            subtitle: Row(
              children: [
                Icon(
                  call["callStatus"] == "missed"
                      ? Icons.call_made_outlined
                      : Icons.call_received,
                  color: call["callStatus"] == "missed" ? Colors.red : Colors.green,
                ),
                SizedBox(width: 5),
                Text(
                  call["time"].toString(),
                  style: AppTextstyle.greysmall10,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
