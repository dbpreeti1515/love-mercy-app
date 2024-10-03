import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/ImmamScreens/ImmamMeetings/immamMeetingController.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../../../utils/AppImages.dart';
import '../../../utils/AppWidgets.dart';
import '../HomeScreen/immamHomeController.dart';

class ImmamMeetings extends GetView<ImmamMeetingsController> {
  @override
  Widget build(BuildContext context) {
    final ImmamMeetingsController controller = Get.put(ImmamMeetingsController());
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding:  EdgeInsets.only(left: w/20.0),
          child: Text("Calls", style: AppTextstyle.whitelarge),
        ),
        backgroundColor: kPrimaryColor,
      ),
      body: Column(
        children: [
          SizedBox(height: h/50,),
          _buildToggleButtons(controller, h, w),
          SizedBox(height: h/50,),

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

  Widget _buildToggleButtons(ImmamMeetingsController controller, double h, double w) {
    return Obx(() => Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            // Switch to Call Requests tab
            controller.isRecentCalls.value = false;
          },
          child: Container(
            height: h / 20, // Adjust height to match the image
            width: w / 2.5, // Adjust width to fit two buttons
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: !controller.isRecentCalls.value ? kPrimaryColor : Colors.white,
              borderRadius: BorderRadius.horizontal(left: Radius.circular(8)),
              border: Border.all(color: kPrimaryColor),
            ),
            child: Text(
              'Call Requests',
              style: TextStyle(
                color: !controller.isRecentCalls.value ? Colors.white : kPrimaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            // Switch to Recent Calls tab
            controller.isRecentCalls.value = true;
          },
          child: Container(
            height: h / 20, // Adjust height to match the image
            width: w / 2.5, // Adjust width to fit two buttons
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: controller.isRecentCalls.value ? kPrimaryColor : Colors.white,
              borderRadius: BorderRadius.horizontal(right: Radius.circular(8)),
              border: Border.all(color: kPrimaryColor),
            ),
            child: Text(
              'Recent Calls',
              style: TextStyle(
                color: controller.isRecentCalls.value ? Colors.white : kPrimaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    ));
  }
  Widget _buildRecentCalls(ImmamMeetingsController controller) {
    return ListView.builder(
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
    );
  }

  Widget _buildCallRequests(ImmamMeetingsController controller) {
    return ListView.builder(
      itemCount: controller.scheduledCalls.length,
      itemBuilder: (context, index) {
        var call = controller.scheduledCalls[index];

        return ScheduledCallCard(
          initial: call['initial'] as String,
          name: call['name'] as String,
          role: call['role'] as String,
          date: call['date'] as String,
          time: call['time'] as String,
          participants: call['participants'] as List<dynamic>,
          onStartCall: () {
            // Handle start call action
          },
          onCancelCall: () {
            // Handle cancel call action
          },
        );
      },
    );
  }
}

