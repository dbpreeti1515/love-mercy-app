import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';

class ZegoCallService {
  static void initZegoCallService({
    required int appID,
    required String appSign,
    required String userID,
    required String userName,
  }) async {
    try {
      await ZegoUIKitPrebuiltCallInvitationService().init(
        appID: appID,
        appSign: appSign,
        userID: userID,
        userName: userName.isNotEmpty ? userName : "Guest User",
        plugins: [ZegoUIKitSignalingPlugin()],
        notificationConfig: ZegoCallInvitationNotificationConfig(
          androidNotificationConfig: ZegoCallAndroidNotificationConfig(
            callIDVisibility: true,
            showFullScreen: true,
          ),
        ),
        ringtoneConfig: ZegoCallRingtoneConfig(
          incomingCallPath: "assets/audio/call.mp3",
          outgoingCallPath: "assets/audio/call.mp3",
        ),
      );
      debugPrint("✅ Zego Call Service Initialized Successfully");
    } catch (e) {
      debugPrint("❌ Error initializing Zego Call Service: $e");
    }
  }
}
