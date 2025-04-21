import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../navbar.dart';
import '../../../utils/AppColour.dart';
import '../../../utils/AppWidgets.dart';
import '../../../utils/appStyle.dart';
import 'immamVideoCallController.dart';

class ImmamvideocallView extends GetView<ImmamvideocallController> {
  final String requestedByName;
  final String requestedbyId;
  final String callRequestId;
  final String date;
  final String time;
  final String duration;

  ImmamvideocallView({
    required this.requestedByName,
    required this.requestedbyId,
    required this.callRequestId,
    required this.date,
    required this.time,
    required this.duration
  });

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    final controller = Get.put(ImmamvideocallController());

    controller.fetchUserData();
    // controller.fetchUserSubscriptionSchedule();

    return Scaffold(
      appBar: AppBar(
        title: Text("Call Details", style: AppTextstyle.whitemid),
        backgroundColor: kPrimaryColor,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(w / 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildDateTimeSection(),
              const SizedBox(height: 20),

              _buildActionButtons(controller, h, w),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Center(
          child: Text(
            'Requested by $requestedByName',
            style: AppTextstyle.blackmid17,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          'Review call details below.',
          style: AppTextstyle.greysmall15,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildDateTimeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Date: $date", style: AppTextstyle.blacksmall),
        SizedBox(height: 10),
        Text("Time: $time", style: AppTextstyle.blacksmall),
        const Divider(),
      ],
    );
  }



  Widget _buildActionButtons(ImmamvideocallController controller, double h, double w) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildCancelButton(h, w),
        _buildJoinCallButton(controller, h, w),
      ],
    );
  }

  Widget _buildCancelButton(double h, double w) {
    return CustomButton(
      text: "Cancel",
      onTap: () {
        Get.back();
      },
      height: h / 17,
      width: w / 2.6,
      textStyle: AppTextstyle.whitemid,
    );
  }

  Widget _buildJoinCallButton(ImmamvideocallController controller, double h, double w) {
    return Obx(() {
      // Check if the call has been scheduled
      bool isCallScheduled = controller.isCallScheduled.value;

      return Column(
        children: [
          // CircleAvatar is shown when the call is scheduled
          if (isCallScheduled)
            CircleAvatar(
              radius: 30,
              backgroundColor: kPrimaryColor,
              child: Icon(Icons.check, color: Colors.white),
            ),
          SizedBox(height: 10),
          CustomButton(
            text: isCallScheduled ? "Call Scheduled" : "Schedule Call",
            onTap: () {
              if (!isCallScheduled) {
                controller.saveScheduledCallToFirebase(
                  callRequestId: callRequestId,
                  requestedById: requestedbyId,
                  requestedByname: requestedByName,
                  date: date,
                  time: time,
                  duration: duration

                  // ImamID: controller.selectedImamDetails['imamID'],
                  // ImamName: controller.selectedImamDetails['imamName'],
                );
              }
            },
            height: h / 17,
            width: w / 2.6,
            textStyle: AppTextstyle.whitemid,
          ),
        ],
      );
    });
  }

}
