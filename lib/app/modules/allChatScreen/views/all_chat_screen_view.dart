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

    // Use a state variable to toggle between Recent and Calls
    final RxBool isRecentSelected = true.obs; // Initial state for Recent tab

    return Scaffold(
      appBar: AppBar(
        title: Text('Chats', style: AppTextstyle.whitemid),
        automaticallyImplyLeading: false,
        toolbarHeight: h/10,
        backgroundColor: kPrimaryColor,
      ),
      body: Column(
        children: [
          // Custom Tab Buttons outside AppBar
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Recent Button
                Obx(() => GestureDetector(
                  onTap: () {
                    isRecentSelected.value = true; // Switch to Recent
                  },
                  child: Container(width: w/2.2,
                    height: h/25,
                    // padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    decoration: BoxDecoration(
                      color: isRecentSelected.value ? kPrimaryColor : Colors.white,
                      border: Border.all(color: kPrimaryColor),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Center(
                      child: Text(
                        "Recent",
                        style: isRecentSelected.value ?AppTextstyle.whitemidlarge:AppTextstyle.primarysmall
                      ),
                    ),
                  ),
                )),
                // SizedBox(width: 10),
                // Calls Button
                Obx(() => GestureDetector(
                  onTap: () {
                    isRecentSelected.value = false; // Switch to Calls
                  },
                  child: Container(height: h/25,
                    width: w/2.2,

                    // padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    decoration: BoxDecoration(
                      color: !isRecentSelected.value ? kPrimaryColor : Colors.white,
                      border: Border.all(color: kPrimaryColor),
                      borderRadius: BorderRadius.only(bottomLeft: Radius.circular(5),topLeft: Radius.circular(5),bottomRight: Radius.circular(5),topRight: Radius.circular(5))
                    ),
                    child: Center(
                      child: Text(
                        "Calls",
                        style: !isRecentSelected.value ? AppTextstyle.whitemidlarge:AppTextstyle.primarysmall,
                      ),
                    ),
                  ),
                )),
              ],
            ),
          ),
          // Tab Content
          Expanded(
            child: Obx(() {
              return isRecentSelected.value
                  ? SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // My Matches Section
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "My Matches",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10),
                          _buildMyMatches(),
                        ],
                      ),
                    ),
                    // Recent Chats List
                    _buildRecentChats(),
                  ],
                ),
              )
                  : _buildCallLogs(); // Show Call Logs if Calls tab is selected
            }),
          ),
        ],
      ),
    );
  }

  // My Matches Section (Horizontal Scrollable)
  Widget _buildMyMatches() {
    final matches = [
      {"name": "Aisha Malik", "avatar": "assets/aisha.png"},
      {"name": "Fatima Rehman", "avatar": "assets/fatima.png"},
      {"name": "Zainab Ahmed", "avatar": "assets/zainab.png"},
      {"name": "Fatima Ali", "avatar": "assets/fatima_ali.png"},
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: matches.length,
        itemBuilder: (context, index) {
          final match = matches[index];
          return Column(
            children: [
              Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: AssetImage(Appimages.FemaleBadge), // Avatar image
                      ),
                      Positioned(
                        bottom: 2,
                        right: 2,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.green, // Online indicator
                            border: Border.all(color: Colors.white, width: 1.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                  // SizedBox(width: 5,),
                  SizedBox(height: 5,width: 5,),
                  Text(match["name"].toString(), style: TextStyle(fontSize: 14)),
                ],
              ),
              SizedBox(height: 5,width: 5,),

            ],
          );
        },
      ),
    );
  }

  // Build the Recent Chats Tab
  Widget _buildRecentChats() {
    return Obx(
          () => ListView.builder(
        physics: NeverScrollableScrollPhysics(), // Prevent scroll conflict with outer scroll
        shrinkWrap: true,
        itemCount: controller.recentChats.length,
        itemBuilder: (context, index) {
          final chat = controller.recentChats[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(Appimages.FemaleBadge),
            ),
            title: Row(
              children: [
                Text(chat["name"].toString() ?? ""),
                if (chat["verified"] == true)
                  const Icon(
                    Icons.verified,
                    color: Colors.purple,
                    size: 16,
                  ),
              ],
            ),
            subtitle: Text(chat["message"].toString() ?? ""),
            trailing: Text(chat["time"].toString() ?? ""),
          );
        },
      ),
    );
  }

  // Build the Calls Tab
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
            title: Text(call["name"].toString() ?? ""),
            subtitle: Text(call["time"].toString() ?? ""),
            trailing: Icon(
              call["callStatus"] == "missed" ? Icons.call_missed : Icons.call,
              color: call["callStatus"] == "missed" ? Colors.red : Colors.green,
            ),
          );
        },
      ),
    );
  }
}
