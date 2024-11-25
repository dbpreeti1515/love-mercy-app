import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/femaleVideoCall/femaleVideocallView.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import '../../../utils/AppWidgets.dart';
import '../../videoCall/videoCallView.dart';
import '../controllers/all_chat_screen_controller.dart';

class AllChatScreenView extends GetView<AllChatScreenController> {
  const AllChatScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    Get.put(AllChatScreenController());
    controller.fetchCallRequests();
    controller.fetchUserData();

    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: EdgeInsets.only(left: w / 30.0),
          child: Text('Calls', style: TextStyle(color: Colors.white, fontSize: 20)),
        ),
        automaticallyImplyLeading: false,
        toolbarHeight: h / 15,
        backgroundColor: kPrimaryColor,
      ),
      body: Column(
        children: [
          SizedBox(height: h / 50),
          _buildToggleButtons(controller, h, w),
          SizedBox(height: h / 50),
          Expanded(
            child: Obx(() {
              return controller.isRecentCalls.value
                  ? _buildRecentCalls(controller)
                  : _buildCallRequests(controller);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButtons(AllChatScreenController controller, double h, double w) {
    return Obx(() => Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () => controller.isRecentCalls.value = false,
          child: Container(
            height: h / 20,
            width: w / 2.5,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: !controller.isRecentCalls.value ? kPrimaryColor: Colors.white,
              borderRadius: BorderRadius.horizontal(left: Radius.circular(8)),
              border: Border.all(color: kPrimaryColor),
            ),
            child: Text(
              'Call Requests',
              style: TextStyle(
                color: !controller.isRecentCalls.value ?  Colors.white : kPrimaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () => controller.isRecentCalls.value = true,
          child: Container(
            height: h / 20,
            width: w / 2.5,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: controller.isRecentCalls.value ?  kPrimaryColor : Colors.white,
              borderRadius: BorderRadius.horizontal(right: Radius.circular(8)),
              border: Border.all(color: kPrimaryColor),
            ),
            child: Text(
              'Recent Calls',
              style: TextStyle(
                color: controller.isRecentCalls.value ? Colors.white :  kPrimaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    ));
  }

  Widget _buildRecentCalls(AllChatScreenController controller) {
    return ListView.builder(
      itemCount: controller.callLogs.length,
      itemBuilder: (context, index) {
        final call = controller.callLogs[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage('assets/avatar_placeholder.png'),
          ),
          title: Text(call["name"].toString()),
          subtitle: Row(
            children: [
              Icon(
                call["callStatus"] == "missed" ? Icons.call_made : Icons.call_received,
                color: call["callStatus"] == "missed" ? Colors.red : Colors.green,
              ),
              SizedBox(width: 5),
              Text(call["time"].toString(), style: TextStyle(color: Colors.grey)),
            ],
          ),
        );
      },
    );
  }
  Widget _buildCallRequests(AllChatScreenController controller) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      } else if (controller.callRequests.isEmpty) {
        return Center(child: Text("No call requests found."));
      } else {
        return ListView.builder(
          itemCount: controller.callRequests.length,
          itemBuilder: (context, index) {
            final callRequest = controller.callRequests[index];
            final invitees = List<String>.from(callRequest['invitees'] ?? []);
            final requestedById = callRequest['requestedBy'];
            final requestedByName = controller.userNames[requestedById] ?? "Unknown";
            final callRequestId = callRequest['id']; // Get the callRequest ID

            // Set roleText based on whether the logged-in user made the request
            final roleText = requestedById == controller.loggeddInUserId.value
                ? "You requested this call"
                : "$requestedByName requested this call";

            return ScheduledCallCard(
              initial: requestedByName[0].toUpperCase(),
              name: requestedByName,
              role: roleText,
              date: callRequest['date'] ?? "Unknown date",
              time: callRequest['timeSlot'] ?? "Unknown time",
              participants: invitees,
              onStartCall: () {
                if (controller.loggedInUserGender.value.toLowerCase() == 'female') {
                  Get.to(() => FemalevideocallView(
                    callRequestId: callRequestId, // Pass the callRequest ID
                    requestedbyId: requestedById,
                    requestedByName: requestedByName,
                    date: callRequest['date'] ?? "Unknown date",
                    time: callRequest['timeSlot'] ?? "Unknown time",
                    invitees: invitees,
                  ));
                  print("Female");
                } else {
                  print("Male");
                  // Get.to(() => VideoCallView()); // Navigate to the standard video call page
                }
              },
              onCancelCall: () {
                print("Cancelled call with $requestedByName");
              },
            );
          },
        );
      }
    });
  }

}
