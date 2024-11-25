import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/navbar.dart';

class ProfileVerifyBadgeScreenController extends GetxController {
  // Observable to manage the avatar image visibility
  var isAvatarVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Trigger avatar image visibility after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      isAvatarVisible.value = true; // Make the avatar visible
    });
    Future.delayed(const Duration(seconds: 4), () {
    Get.offAll(() =>  CustomNavigationBar());
    });
  }
}
