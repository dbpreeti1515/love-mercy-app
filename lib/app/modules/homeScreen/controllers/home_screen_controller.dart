import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/notificationservice/fcm_Service.dart';
import 'package:inloveandmercy/app/modules/notificationservice/notificationService.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../../MyScheduled/mySchedulecCallController.dart';
import '../../notificationservice/local_notification_service.dart';
import '../../../data/Model/Profiles.dart';
import '../../session_Management/sessionManagement.dart';
import 'package:permission_handler/permission_handler.dart';

class HomeScreenController extends GetxController {
  static HomeScreenController get instance=> Get.find();
  final myscheduleCallController = MyschedulecallController();
  // NotificationService notificationService = NotificationService();
  final sessionManager = SessionManager();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var scheduledCalls = <Map<String, dynamic>>[].obs;
  var userName = ''.obs;
  var profileCompletion = 0.0.obs;
  var isLoading = true.obs;
  var recentViews = <Profile>[].obs;
  var AllProfilesViews = <Profile>[].obs;
  var newMatches = <Profile>[].obs;
  var matches = <Profile>[].obs;
  var likes = <Profile>[].obs;
  var Profilelikesme = <Profile>[].obs;
  String currentUserGender = '';
  String currentUserID = '';
  RxString selectedTimeZone = ''.obs;
  RxString femaleTimeZone = ''.obs;

  var subcriptionPlan = ''.obs;
  var subscriptionStatus = ''.obs; // Observable for subscription status
  var loggedInUserName = ''.obs; // Store logged-in user name
  var loggedInUserGender = ''.obs; // Store logged-in user gender
  var loggedInUserid = ''.obs; // Store logged-in user ID
  var availability = <Map<String, dynamic>>[]
      .obs; // Observable for availability data

  @override
  Future<void> getPlayerId() async {
    final user = await OneSignal.User.pushSubscription.id;
    print("OneSignal Player ID: $user");
  }
  void initState() {
    print("home1");
    // notificationService.requestNotificationPermission();
    // notificationService.getDeviceToken();
    // if (Get.context != null) {
    //   notificationService.firebaseInit(Get.context!);
    // }if (Get.context != null) {
    //   notificationService.setupInteractMessage(Get.context!);
    // }
    FcmService.firebaseInit();
    print("home2");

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
    initState();
    getPlayerId();
    checkAndRequestPermissions();
    listenToScheduledCalls();
    listenToImamCalls();
    listenForMeetingDeletions();
    print("myschedule call ${scheduledCalls}");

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
          femaleTimeZone.value = userData['femaleTimeZone']??"";
          print(selectedTimeZone);
          print("1111111");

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
          await fetchLikes();
          await fetchAvailability();
          await fetchAllProfiles();
          await fetchInterestShown();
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
  Future<void> fetchLikes() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("User ID is null. Cannot fetch liked profiles.");
        return;
      }

      // Fetch the logged-in user's document
      final userDoc = await _firestore.collection('users').doc(userId).get();

      // Get the list of liked profile IDs
      List<String> likedProfileIds = List<String>.from(
          userDoc.data()?['likedProfiles'] ?? []);

      if (likedProfileIds.isNotEmpty) {
        // Fetch profiles of users that the logged-in user has liked
        final likedProfilesSnapshot = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: likedProfileIds)
            .get();

        likes.value = likedProfilesSnapshot.docs.map((doc) =>
            Profile.fromMap(doc.data(), doc.id)).toList();
        print("Liked Profiles: $likes");
      } else {
        likes.clear();
      }
    } catch (e) {
      print("Error fetching liked profiles: $e");
    }

  }
  Future<void> fetchInterestShown() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null) {
        print("User ID is null. Cannot fetch liked profiles.");
        return;
      }

      // Fetch the logged-in user's document
      final userDoc = await _firestore.collection('users').doc(userId).get();

      // Get the list of users who liked the logged-in user
      List<String> likedByIds = List<String>.from(userDoc.data()?['likedBy'] ?? []);

      if (likedByIds.isNotEmpty) {
        // Fetch details of users who liked the logged-in user
        final likedProfilesSnapshot = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: likedByIds)
            .get();

        // Update Profilelikesme with the fetched data
        Profilelikesme.value = likedProfilesSnapshot.docs
            .map((doc) => Profile.fromMap(doc.data(), doc.id))
            .toList();

        print("✅ Profiles that liked me: ${Profilelikesme.length}");
      } else {
        Profilelikesme.clear();
        print("ℹ️ No users have liked this profile yet.");
      }
    } catch (e) {
      print("❌ Error fetching liked me data: $e");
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

      // Get user document
      final userDoc = await _firestore.collection('users').doc(userId).get();
      Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>? ?? {};

      // Fetch matched user IDs from 'matches' field
      List<String> matchedUserIds = List<String>.from(userData['matches'] ?? []);

      if (matchedUserIds.isNotEmpty) {
        final matchedProfilesSnapshot = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: matchedUserIds)
            .get();

        matches.value = matchedProfilesSnapshot.docs
            .map((doc) => Profile.fromMap(doc.data(), doc.id))
            .toList();
      } else {
        matches.clear();
      }
    } catch (e) {
      print("❌ Error fetching matches: $e");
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

          DateTime today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
          Map<String, Map<String, dynamic>> validAvailabilityData = {};

          // Keep only today and future dates
          availabilityData.forEach((dateKey, value) {
            DateTime date = DateTime.parse(dateKey);
            DateTime dateOnly = DateTime(date.year, date.month, date.day);

            if (!dateOnly.isBefore(today)) {  // Keeps today and future dates
              validAvailabilityData[dateKey] = {
                'timeSlots': List<String>.from(value['timeSlots'] ?? []),
                'timeZone': value['timeZone'] ?? selectedTimeZone.value,
              };
            }
          });

          // Update the availability list with filtered data
          availability.value = validAvailabilityData.entries
              .map((entry) => {
            'date': entry.key,
            'timeSlots': List<String>.from(entry.value['timeSlots'] ?? []),
            'timeZone': entry.value['timeZone'] ?? '',
          })
              .toList();

          // Remove only past dates from Firestore
          await _firestore.collection('users').doc(userId).update({
            'availability': validAvailabilityData,
          });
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

  void listenToScheduledCalls() {
    _listenToCalls('ScheduledCalls');
  }

  void listenToImamCalls() {
    _listenToCalls('ImamCalls');
  }

  void _listenToCalls(String collectionName) {
    isLoading.value = true;
    try {
      sessionManager.getUserSession().then((session) {
        final userId = session['userId'];

        if (userId != null) {
          // Create streams for each query
          final streams = [
            _firestore
                .collection(collectionName)
                .where('scheduledById', isEqualTo: userId)
                .snapshots(),
            _firestore
                .collection(collectionName)
                .where('requestedById', isEqualTo: userId)
                .snapshots(),
            _firestore
                .collection(collectionName)
                .where('ImamID', isEqualTo: userId)
                .snapshots(),
          ];

          // Listen to each stream and process the results
          for (var stream in streams) {
            stream.listen((snapshot) {
              final calls = snapshot.docs.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                data['id'] = doc.id;
                data['collection'] = collectionName;
                data['sourceCollection'] =
                    collectionName; // Add source collection
                return data;
              }).toList();

              // Update the scheduledCalls list with deduplicated data
              _updateScheduledCalls(calls);
            });
          }
        }
      });
    } catch (e) {
      print("Error listening to $collectionName: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void _updateScheduledCalls(List<Map<String, dynamic>> newCalls) {
    final Map<String, Map<String, dynamic>> uniqueCalls = {};

    // Add existing calls to the map
    for (var call in scheduledCalls) {
      uniqueCalls[call['callerId']] = call;
    }

    // Add or update calls with new data
    for (var call in newCalls) {
      uniqueCalls[call['callerId']] = call;
    }

    // Update the observable list with deduplicated calls
    scheduledCalls.assignAll(uniqueCalls.values.toList());
  }

  // Cancel and delete a call for both Scheduled and Imam Calls
  Future<void> cancelAndDeleteScheduledCall(String callerId) async {
    isLoading.value = true;
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null || userId.isEmpty) {
        Get.snackbar("Error", "User ID is missing. Cannot cancel the call.");
        return;
      }

      // Cancel and delete from ScheduledCalls
      await _cancelAndDeleteCallFromCollection(
          'ScheduledCalls', callerId, userId);

      // Cancel and delete from ImamCalls
      await _cancelAndDeleteCallFromCollection('ImamCalls', callerId, userId);

      Get.snackbar(
        "Success",
        "Call canceled and removed successfully.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to cancel and delete the call: $e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _cancelAndDeleteCallFromCollection(
      String collectionName, String callerId, String userId) async {
    final querySnapshot = await _firestore
        .collection(collectionName)
        .where('callerId', isEqualTo: callerId)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      final callDoc = querySnapshot.docs.first;
      final callData = callDoc.data();

      // Move the call to CanceledCalls collection
      await _firestore
          .collection('CanceledCalls')
          .doc(callData['callerId'])
          .set({
        ...callData,
        'canceledById': userId,
        'canceledAt': Timestamp.now(),
      });

      // Delete the original call document
      await callDoc.reference.delete();

      // Remove the call from the observable list
      scheduledCalls.removeWhere((call) => call['callerId'] == callerId);
    }
  }

  // Listen for meeting deletions
  void listenForMeetingDeletions() {
    _listenForDeletions('ScheduledCalls');
    _listenForDeletions('ImamCalls');
  }

  void _listenForDeletions(String collectionName) {
    _firestore.collection(collectionName).snapshots().listen((snapshot) {
      for (var change in snapshot.docChanges) {
        if (change.type == DocumentChangeType.removed) {
          final callerId = change.doc['callerId'];
          scheduledCalls.removeWhere((call) => call['callerId'] == callerId);
          print("Meeting with ID $callerId removed from $collectionName.");
        }
      }
    });
  }




}
