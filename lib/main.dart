import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'app/modules/session_Management/sessionManagement.dart';
import 'app/routes/app_pages.dart';

// Define the navigator key for navigation
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// Local Notification instance
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  // Lock orientation to portrait mode
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  Stripe.publishableKey = "pk_live_51P6vYERuxro6TCCjsxk6FykvRdZp1f6kyBHUlPbdxEnH7VwHl01Avc3vVL1OmXIBnA1bhlgvE1uNXpTQkDh9xLI300M1QwZFOL";
  await Stripe.instance.applySettings();
  // OneSignal Initialization
  OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
  OneSignal.initialize("9da374b6-248f-49cd-99c5-c76be59cda80");
  OneSignal.Notifications.requestPermission(true);
  // Initialize Local Notifications
  await _initializeLocalNotifications();

  // Listen for notification clicks
  OneSignal.Notifications.addClickListener(
      (OSNotificationClickEvent event) async {
    print("🔹 Notification clicked: ${event.notification.additionalData}");
    String? screen = event.notification.additionalData?["screen"];

    if (screen != null) {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString("pending_screen", screen);

      if (navigatorKey.currentState != null) {
        navigateToScreen(screen);
      }
    }
  });

  // Listen for foreground notifications and display them
  OneSignal.Notifications.addForegroundWillDisplayListener((event) {
    print("🔹 Foreground Notification: ${event.notification.body}");

    if (GetPlatform.isAndroid) {
      _showLocalNotification(event.notification);
    }
  });

  runApp(MyApp(navigatorKey: navigatorKey));
}

class MyApp extends StatefulWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  const MyApp({super.key, required this.navigatorKey});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    _checkForNotification();
  }

  void _checkForNotification() async {
    final prefs = await SharedPreferences.getInstance();
    String? screen = prefs.getString("pending_screen");

    if (screen != null) {
      print("🔹 Navigating to screen from saved notification: $screen");
      prefs.remove("pending_screen");

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (navigatorKey.currentState != null) {
          navigateToScreen(screen);
        }
      });
      // Permission observer (corrected)
      OneSignal.Notifications.addPermissionObserver((hasPermission) {
        print("🔹 Notification permission granted: $hasPermission");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: widget.navigatorKey,
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    );
  }
}

/// Function to navigate based on notification data
/// Function to navigate based on notification data and session validation
void navigateToScreen(String screen) async {
  final SessionManager sessionManager = SessionManager();
  final session = await sessionManager.getUserSession();
  final userId = session['userId'];
  final userType = session['userType'];

  if (userId == null) {
    print("🔹 User is not logged in, redirecting to login...");
    navigatorKey.currentState!.pushNamed(Routes.GET_START);
    return;
  }

  print("🔹 User is logged in, navigating to: $screen");

  switch (screen) {
    case "subscription":
      navigatorKey.currentState!.pushNamed(Routes.MY_SUBCRIPTION_SCREEN);
      break;
    case "home":
      if (userType == "imam") {
        navigatorKey.currentState!.pushNamed(Routes.Imam_Nav_Bar); // Imam's home page
      } else {
        navigatorKey.currentState!.pushNamed(Routes.ALL_CHAT_SCREEN); // Regular user's home
      }
      break;
    case "likes":
      navigatorKey.currentState!.pushNamed(Routes.MY_INTEREST_SHOWN);
      break;
    case "match":
      navigatorKey.currentState!.pushNamed(Routes.MY_MATCH_SCREEN);
      break;
    case "callSchedule":
      navigatorKey.currentState!.pushNamed(Routes.MY_SCHEDULECALLSCREEN_SCREEN);
      break;
    case "notification":
      navigatorKey.currentState!.pushNamed(Routes.NOTIFICATION_SCREEN);
      break;
    case "imamCallRequest":
      navigatorKey.currentState!.pushNamed(Routes.Imam_Nav_Bar);
      break;

    default:
      navigatorKey.currentState!.pushNamed(Routes.SPLASH_SCREEN);
  }
}

/// 🔔 Initialize Local Notifications
Future<void> _initializeLocalNotifications() async {
  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel', // ID
    'High Importance Notifications',
    description: 'Used for critical notifications',
    importance: Importance.high, // Ensure it's HIGH priority
    playSound: true,
    enableVibration: true,
  );

  final AndroidInitializationSettings androidSettings =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  final DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
  );

  final InitializationSettings settings = InitializationSettings(
    android: androidSettings,
    iOS: iosSettings, // Include iOS settings here
  );

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  await flutterLocalNotificationsPlugin.initialize(
    settings,
    onDidReceiveNotificationResponse: (NotificationResponse response) async {
      if (response.payload != null) {
        navigateToScreen(response.payload!);
      }
    },
  );
}

/// 🔔 Show Foreground Notifications
Future<void> _showLocalNotification(OSNotification notification) async {
  const AndroidNotificationDetails androidPlatformChannelSpecifics =
      AndroidNotificationDetails(
    'channel_id',
    'Channel Name',
    channelDescription: 'This is the notification channel description',
    importance: Importance.max,
    priority: Priority.high,
    showWhen: true,
  );

  const NotificationDetails platformChannelSpecifics =
      NotificationDetails(android: androidPlatformChannelSpecifics);

  String? screen = notification.additionalData?["screen"];

  await flutterLocalNotificationsPlugin.show(
    notification.notificationId?.hashCode ?? 0,
    notification.title ?? "New Notification",
    notification.body ?? "",
    platformChannelSpecifics,
    payload: screen, // Pass the screen name as payload
  );
}
