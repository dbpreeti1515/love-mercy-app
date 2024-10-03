import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/ImmamScreens/upcomingAppointment/upcomingAppointmentController.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

class UpcommingAppointment extends GetView<UpcomingAppointmentController>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Scaffold(
      appBar: AppBar(
        title: Text("Upcomming Appointment",style: AppTextstyle.whitelarge,),
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back_ios)),
      ),
    );
  }

}
