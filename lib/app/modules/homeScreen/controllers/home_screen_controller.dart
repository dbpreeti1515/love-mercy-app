import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../../notificationservice/local_notification_service.dart';
import '../../../data/Model/Profiles.dart';
import '../../session_Management/sessionManagement.dart';
import 'package:permission_handler/permission_handler.dart';

class HomeScreenController extends GetxController {
  static HomeScreenController get instance=> Get.find();

  final sessionManager = SessionManager();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var userName = ''.obs;
  var profileCompletion = 0.0.obs;
  var isLoading = true.obs;
  var recentViews = <Profile>[].obs;
  var AllProfilesViews = <Profile>[].obs;
  var newMatches = <Profile>[].obs;
  var matches = <Profile>[].obs;
  String currentUserGender = '';
  String currentUserID = '';
  var selectedTimeZone = ''.obs;
  var subcriptionPlan = ''.obs;
  var subscriptionStatus = ''.obs; // Observable for subscription status

  var availability = <Map<String, dynamic>>[]
      .obs; // Observable for availability data

  @override
  void initState() {

    // 1. This method call when app in terminated state and you get a notification
    // when you click on notification app open from terminated state and you can get notification data in this method

    FirebaseMessaging.instance.getInitialMessage().then(
          (message) {
        print("FirebaseMessaging.instance.getInitialMessage");
        if (message != null) {
          print("New Notification");
          // if (message.data['_id'] != null) {
          //   Navigator.of(context).push(
          //     MaterialPageRoute(
          //       builder: (context) => DemoScreen(
          //         id: message.data['_id'],
          //       ),
          //     ),
          //   );
          // }
        }
      },
    );
    // 2. This method only call when App in forground it mean app must be opened
    FirebaseMessaging.onMessage.listen(
          (message) {
        print("FirebaseMessaging.onMessage.listen");
        if (message.notification != null) {
          print(message.notification!.title);
          print(message.notification!.body);
          print("message.data11 ${message.data}");
          LocalNotificationService.createanddisplaynotification(message);

        }
      },
    );
    // 3. This method only call when App in background and not terminated(not closed)
    FirebaseMessaging.onMessageOpenedApp.listen(
          (message) {
        print("FirebaseMessaging.onMessageOpenedApp.listen");
        if (message.notification != null) {
          print(message.notification!.title);
          print(message.notification!.body);
          print("message.data22 ${message.data['_id']}");
        }
      },
    );
  }
  @override
  void onInit() {
    super.onInit();
    fetchUserData();
    checkAndRequestPermissions();

  }

  @override
  void onReady() {
    super.onReady();
    fetchUserData(); // Reload data when the page becomes visible
  }

  // Call this method when you need to reload the data explicitly
  Future<void> reloadData() async {
    isLoading.value = true;
    await fetchUserData(); // Reload all data

    isLoading.value = false;
  }
  Future<void> fetchUserData() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      final userType = session['userType'];

      if (userId != null && userType != null) {
        final userDoc = await _firestore
            .collection(userType == "imam" ? 'imams' : 'users')
            .doc(userId)
            .get();

        if (userDoc.exists) {
          final userData = userDoc.data()!;
          userName.value = userData['name'] ?? 'Guest';
          profileCompletion.value = (userData['profileCompletionPercentage'] ?? 0);
          currentUserGender = userData['gender'] ?? '';
          currentUserID = userId;
          subscriptionStatus.value =userData['subscription_status'];

          // Check subscription details
          final status = userData['subscription_status'];
          final expiryDate = userData['subscription_expiry_date'] != null
              ? userData['subscription_expiry_date'].toDate()
              : null;

          if (status == 'active' && expiryDate != null) {
            DateTime today = DateTime.now();
            // If the subscription has expired today, update the status and clear subscription fields
            if (expiryDate.isAtSameMomentAs(today) || expiryDate.isBefore(today)) {
              await _firestore.collection(userType == "imam" ? 'imams' : 'users').doc(userId).update({
                'subscription_status': 'inactive',
                'subscription_plan': '',
                'subscription_price': '',
                'subscription_duration': '',
                'subscription_buy_date': null,
                'subscription_expiry_date': null,
                'subscription_max_profile_visit': '10',
              });
              subcriptionPlan.value = '';
              subscriptionStatus.value = 'inactive'; // Update status to 'inactive'
              print("Subscription status updated to inactive");
              print("Subscription status updated to $subscriptionStatus");
            }
          }

          // Proceed to fetch other data
          await fetchRecentlyViewedProfiles();
          await fetchMatches();
          await fetchAvailability();
          await fetchAllProfiles();
        }
      }
    } catch (e) {
      print("Error fetching user data: $e");
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> fetchAllProfiles() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      final userDoc = await _firestore.collection('users').doc(userId).get();

      if (userId == null || !userDoc.exists) return;

      final currentUserGender = userDoc.data()?['gender'] ?? '';
      final oppositeGender = currentUserGender == 'Male' ? 'Female' : 'Male';

      final allProfileSnapshot = await _firestore
          .collection('users')
          .where('gender', isEqualTo: oppositeGender)
          .limit(10)
          .get();

      if (allProfileSnapshot.docs.isNotEmpty) {
        AllProfilesViews.value = allProfileSnapshot.docs.map((doc) {
          return Profile.fromMap(doc.data(), doc.id);
        }).toList();
      } else {
        AllProfilesViews.clear();
      }
    } catch (e) {
      print("Error fetching opposite gender profiles: $e");
    }
  }

  Future<void> fetchRecentlyViewedProfiles() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      if (userId == null) return;

      final recentlyViewedSnapshot = await _firestore
          .collection('users')
          .where('recentViews', arrayContains: userId)
          .limit(10)
          .get();

      if (recentlyViewedSnapshot.docs.isNotEmpty) {
        recentViews.value = recentlyViewedSnapshot.docs.map((doc) {
          return Profile.fromMap(doc.data(), doc.id);
        }).toList();
      } else {
        recentViews.clear();
      }
    } catch (e) {
      print("Error fetching recently viewed profiles: $e");
    }
  }

  Future<void> fetchMatches() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("User ID is null. Cannot fetch matches.");
        return;
      }

      final userDoc = await _firestore.collection('users').doc(userId).get();
      List<String> matchedByIds = List<String>.from(
          userDoc.data()?['matchedBy'] ?? []);

      if (matchedByIds.isNotEmpty) {
        final matchedProfilesSnapshot = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: matchedByIds)
            .get();

        matches.value = matchedProfilesSnapshot.docs.map((doc) =>
            Profile.fromMap(doc.data(), doc.id)).toList();
      } else {
        matches.clear();
      }
    } catch (e) {
      print("Error fetching matches: $e");
    }
  }

  Future<void> fetchAvailability() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      DocumentSnapshot userDoc = await _firestore.collection('users').doc(userId).get();
      if (userDoc.exists && userDoc.data() != null) {
        final data = userDoc.data() as Map<String, dynamic>;

        if (data['availability'] != null) {
          Map<String, dynamic> availabilityData = data['availability'];
          selectedTimeZone.value = availabilityData['timeZone'] ?? '';

          DateTime today = DateTime.now();
          Map<String, Map<String, dynamic>> validAvailabilityData = {};
          bool hasPastDates = false;

          // Filter availability for current and future dates only
          availability.value = availabilityData.entries
              .where((entry) {
            DateTime date = DateTime.parse(entry.key);
            if (date.isAfter(today) || date.isAtSameMomentAs(today)) {
              validAvailabilityData[entry.key] = {
                'timeSlots': List<String>.from(entry.value['timeSlots'] ?? []),
                'timeZone': entry.value['timeZone'] ?? selectedTimeZone.value,
              };
              return true;
            } else {
              hasPastDates = true; // Flag if past dates are found
              return false;
            }
          })
              .map((entry) => {
            'date': entry.key,
            'timeSlots': List<String>.from(entry.value['timeSlots'] ?? []),
            'timeZone': entry.value['timeZone'] ?? '',
          })
              .toList();

          // If past dates exist, update Firestore to remove them
          if (hasPastDates) {
            await _firestore.collection('users').doc(userId).update({
              'availability': validAvailabilityData,
            });
          }
        } else {
          availability.clear();
        }
      }
    } catch (e) {
      print("Error fetching availability: $e");
      availability.clear();
    }
  }
  Future<void> checkAndRequestPermissions() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
      Permission.microphone,
      Permission.notification,
      Permission.phone, // For phone call permissions
    ].request();

    // Check individual permissions
    if (statuses[Permission.camera]?.isDenied ?? true) {
      await _showPermissionDialog("Camera Permission is required for video calls.");
    }

    if (statuses[Permission.microphone]?.isDenied ?? true) {
      await _showPermissionDialog("Microphone Permission is required for audio during video calls.");
    }

    if (statuses[Permission.notification]?.isDenied ?? true) {
      await _showPermissionDialog("Notification Permission is required to receive important updates.");
    }

    if (statuses[Permission.phone]?.isDenied ?? true) {
      await _showPermissionDialog("Phone Permission is required for making calls.");
    }
  }

  Future<void> _showPermissionDialog(String message) async {
    Get.defaultDialog(
      title: "Permission Required",
      middleText: message,
      textConfirm: "Go to Settings",
      onConfirm: () {
        openAppSettings(); // Opens the app settings page
      },
      textCancel: "Cancel",
    );
  }

}
