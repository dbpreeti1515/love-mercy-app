import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/homeScreen/controllers/home_screen_controller.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import '../../../main.dart';
import '../../data/Model/userSignupModel.dart';
import '../MyScheduled/mySchedulecCallController.dart';
import '../session_Management/sessionManagement.dart'; // Import SessionManager
import 'package:http/http.dart' as http;

class NotificationService {
  final HomeScreenController homeScreenController = HomeScreenController();
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  Rxn<UserModel?> user = Rxn<UserModel?>();

  // Flag to prevent duplicate notifications
  bool isNotificationAlreadyShown = false;

  Future<void> initialize() async {
    print("[DEBUG] Initializing Firebase...");
    await Firebase.initializeApp();
    print("[DEBUG] Firebase initialized.");
    print("[DEBUG] Requesting notification permissions...");
    await _requestPermission();
    print("[DEBUG] Initializing local notifications...");
    await _initializeLocalNotifications();
    print("[DEBUG] Setting up foreground notification handler...");
    setupForegroundNotificationHandler();
    print("[DEBUG] Setting up background notification handler...");
    // _setupBackgroundNotificationHandler();
    // print("[DEBUG] Setting up token refresh handler...");
    _setupTokenRefreshHandler();
    print("[DEBUG] Handling notifications in terminated state...");
    _handleTerminatedNotification();
    print("[DEBUG] Notification service initialization complete.");
  }

  Future<void> _requestPermission() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    print(
        "[DEBUG] Notification permission status: ${settings.authorizationStatus}");
    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      print("[DEBUG] User declined or has not accepted permissions.");
    }
  }

  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidInitializationSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosInitializationSettings =
    DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      defaultPresentAlert: true,
      defaultPresentBadge: true,
      defaultPresentSound: true,
    );
    const InitializationSettings initializationSettings =
    InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosInitializationSettings,
    );

    print("[DEBUG] Initializing FlutterLocalNotificationsPlugin...");
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        print("[DEBUG] Notification tapped: ${response.payload}");

        if (response.payload != null && response.payload!.isNotEmpty) {
          try {
            // Parse the payload safely
            Map<String, dynamic> data = jsonDecode(response.payload!);
            if (data.containsKey("screen")) {
              _handleNotificationNavigation(data);
            } else {
              print("[ERROR] 'screen' key is missing in payload");
            }
          } catch (e) {
            print("[ERROR] Failed to parse notification payload: $e");
          }
        } else {
          print("[ERROR] Notification payload is null or empty");
        }
      },
    );
  }

  void setupForegroundNotificationHandler() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("[DEBUG] Foreground notification received: ${message.data}");

      // Only show manual notification if the message does NOT already have a "notification" payload
      if (message.notification == null) {
        // showNotification(message.data);
      } else {
        print(
            "[DEBUG] iOS will handle notification display, skipping manual notification.");
      }
    });
  }

  // void setupForegroundNotificationHandler() {
  //    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  //       if (!isNotificationAlreadyShown) {
  //          isNotificationAlreadyShown = true; // Set flag
  //          showNotification(message.data);
  //       }
  //    });
  // }

  void _setupBackgroundNotificationHandler() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  /// 🔔 Show Foreground Notifications
  Future<void> showLocalNotification(OSNotification notification) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      'default_channel', // Unique channel ID
      'Default', // Visible channel name
      channelDescription: 'This is the notification channel description',
      importance: Importance.max,
      priority: Priority.high,
      enableVibration: true,
      showWhen: true,

    );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );

    await _flutterLocalNotificationsPlugin.show(
      notification.notificationId?.hashCode ?? 0,
      notification.title ?? "New Notification",
      notification.body ?? "",
      platformChannelSpecifics,
    );
  }
  void _handleNotificationNavigation(Map<String, dynamic> data) {
    print("[DEBUG] Handling notification navigation: $data");

    String? screen;

    if (data.containsKey("screen")) {
      screen = data["screen"];
    } else if (data.containsKey("custom")) {
      try {
        Map<String, dynamic> customData = jsonDecode(data["custom"]);
        if (customData.containsKey("a") && customData["a"].containsKey("screen")) {
          screen = customData["a"]["screen"];
        }
      } catch (e) {
        print("[ERROR] Failed to extract screen from custom payload: $e");
      }
    }

    if (screen != null) {
      print("[DEBUG] Navigating to screen: $screen");
      Get.toNamed(screen);
    } else {
      print("[ERROR] No valid screen found in notification payload");
    }
  }



  Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
    print("[DEBUG] Background notification received: ${message.messageId}");

    // Do not manually show notification if FCM already delivers it
    if (message.notification == null) {
      // showNotification(message.data);
    } else {
      print("[DEBUG] iOS will handle background notification.");
    }
  }


  Future<String> getToken() async {
    String token = await _firebaseMessaging.getToken() ?? '';
    print("[DEBUG] FCM Token retrieved: $token");
    return token;
  }

  Future<String> getPlayerId() async {
    String playerToken = await OneSignal.User.pushSubscription.id.toString();
    // final user = await OneSignal.User.pushSubscription.id;
    print("OneSignal Player ID: $playerToken");
    return playerToken;
  }

  void _setupTokenRefreshHandler() {
    _firebaseMessaging.onTokenRefresh.listen((newToken) {
      print("[DEBUG] Token refreshed: $newToken");
    });
  }

  // void _handleTerminatedNotification() {
  //    FirebaseMessaging.instance
  //        .getInitialMessage()
  //        .then((RemoteMessage? message) {
  //       if (message != null) {
  //          print("[DEBUG] Notification opened from terminated state: ${message.data}");
  //          _navigateToNotificationScreen();
  //       }
  //    });
  // }
  void _handleTerminatedNotification() {
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        print(
            "[DEBUG] Notification opened from terminated state: ${message.data}");
        if (message.data['notificationType'] == 'incoming_call') {
          _showIncomingCallPopup(
            callId: message.data['callId'] ?? '',
            initiatorName: message.data['initiatorName'] ?? 'Unknown Caller',
            ScheduleById: message.data['scheduleById'] ?? '',
            ScheduleByName: message.data['scheduleByName'] ?? '',
            userId: message.data['userId'],
            userName: message.data['userName'],
          );
        }
      }
    });
  }

  Future<void> sendOneSignalNotification(
      String playerId, String description, String tittle,String screen) async {
    const String oneSignalAppId =
        "9da374b6-248f-49cd-99c5-c76be59cda80"; // Your App ID
    String oneSignalRestApiKey ="os_v2_app_twrxjnrer5e43gofy5v6lhg2qcmjarwyrboesv5tyedzoxmyaeabv3hodhbjnht64n2kjjhvnte3vf5lrcwu7n575lblqfqxbqrxpxy";
         // Replace with the correct key
    String url = "https://onesignal.com/api/v1/notifications";

    try {
      print("Sending notification to player ID: $playerId");
      print("Using OneSignal App ID: $oneSignalAppId");
      print("Using REST API Key: $oneSignalRestApiKey");

      var response = await http.post(Uri.parse(url),
          headers: {
            "Content-type": "application/json",
            "Authorization": "Bearer $oneSignalRestApiKey",
          },
          body: jsonEncode({
            "app_id": oneSignalAppId,
            "contents": {"en": description},
            "include_player_ids": [playerId],
            "headings": {"en": tittle},
            "data": {"screen": screen}
          }));
      if (response.statusCode == 200) {
        print("✅ Notification Sent Successfully!");
      } else {
        print("❌ Failed to send notification: ${response.body}");
      }
    } on Exception catch (e) {
      // print("❌ Failed to send notification: $e");
    }
  }

  // Future<void> sendPushNotification(
  //     String token, String title, String body) async {
  //   Uri url = Uri.parse(
  //       "https://sendnotification-rnl64e75aa-uc.a.run.app"); // ✅ Updated URL
  //
  //   Map<String, dynamic> notificationData = {
  //     "token": token,
  //     "title": title,
  //     "body": body,
  //   };
  //
  //   try {
  //     var response = await http.post(
  //       url,
  //       headers: {"Content-Type": "application/json"},
  //       body: jsonEncode(notificationData),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       print("✅ Push notification sent successfully!");
  //     } else {
  //       print("❌ Failed to send push notification: ${response.body}");
  //     }
  //   } catch (e) {
  //     print("❌ Error sending push notification: $e");
  //   }
  // }

  void _showIncomingCallPopup({
    required String callId,
    required String initiatorName,
    required String ScheduleById,
    required String ScheduleByName,
    required String? userId,
    required String? userName,
  }) {
    final context = navigatorKey.currentContext;
    if (context != null) {
      Get.to(() => IncomingCallScreen(
            callId: callId,
            initiatorName: initiatorName,
            scheduleById: ScheduleById,
            scheduleByName: ScheduleByName,
            userId: userId,
            userName: userName,
          ));
    } else {
      print(
          "[DEBUG] Navigator context is null, cannot show incoming call screen.");
    }
  }
}
