import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

class NotificationSettings extends GetView<NotificationSettingController> {
  @override
  final NotificationSettingController controller = Get.put(NotificationSettingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,
        title: Text('Notifications', style: AppTextstyle.whitelarge),
        backgroundColor: kPrimaryColor, // Match the purple color in the image
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Get.back(); // Navigate back
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Using Obx to make the toggle reactive
            Obx(() => _buildSwitchTile('New Invitations', controller.newInvitations.value, (value) {
              controller.toggleNewInvitations(value);
            })),
            Obx(() => _buildSwitchTile('New Accepts', controller.newAccepts.value, (value) {
              controller.toggleNewAccepts(value);
            })),
            Obx(() => _buildSwitchTile('Message', controller.messageNotifications.value, (value) {
              controller.toggleMessageNotifications(value);
            })),
          ],
        ),
      ),
    );
  }

  // Helper function to build the SwitchListTile for each notification setting
  Widget _buildSwitchTile(String title, bool currentValue, Function(bool) onChanged) {
    return SwitchListTile(
      title: Text(title,style: AppTextstyle.blackmid17,),
      value: currentValue,
      onChanged: onChanged,
      activeColor: kPrimaryColor, // Matches the purple color in the image
    );
  }
}

class NotificationSettingController extends GetxController {
  var newInvitations = false.obs;
  var newAccepts = false.obs;
  var messageNotifications = false.obs;

  // Toggles for each notification setting
  void toggleNewInvitations(bool value) {
    newInvitations.value = value;
  }

  void toggleNewAccepts(bool value) {
    newAccepts.value = value;
  }

  void toggleMessageNotifications(bool value) {
    messageNotifications.value = value;
  }
}
