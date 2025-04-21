import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:intl/intl.dart';
import 'package:rxdart/rxdart.dart';

import 'app/modules/homeScreen/controllers/home_screen_controller.dart';
import 'app/modules/notificationservice/notificationService.dart';
import 'app/modules/requestCallUser/requestUserCallView.dart';
import 'app/modules/session_Management/sessionManagement.dart';

class NotificationScreen extends StatefulWidget {
  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final SessionManager _sessionManager = SessionManager();
  final Homecontroller = HomeScreenController.instance;

  bool isClearing = false; // State variable

  String? userId;

  @override
  void initState() {
    super.initState();
    fetchUserId();
  }

  Future<void> fetchUserId() async {
    final session = await _sessionManager.getUserSession();
    setState(() {
      userId = session['userId'];
    });
  }
  Future<void> clearAllNotifications() async {
    if (isClearing) return; // Prevent multiple taps

    setState(() {
      isClearing = true; // Show full-screen loader
    });
    try {

      final querySnapshot = await _firestore
          .collection('Notifications')
          .where('toUserId', isEqualTo: userId)
          .get();

      for (var doc in querySnapshot.docs) {
        await doc.reference.delete();
      }

      Get.snackbar(
        "Success",
        "All notifications cleared.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to clear notifications.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      print("Error clearing notifications: $e");
    }
    finally {
      setState(() {
        isClearing = false; // Hide loader
      });
    }
  }
  Future<void> updateNotificationStatus(String notificationId, String newStatus) async {
    try {
      final notificationSnapshot = await _firestore.collection('Notifications').doc(notificationId).get();

      if (!notificationSnapshot.exists) {
        print("Notification not found: $notificationId");
        return;
      }

      final notificationData = notificationSnapshot.data()!;
      final requestedBy = notificationData['byUserId'] ?? '';
      final requestedByName = notificationData['RequestSentToUsername'] ?? ''; // Fixed trailing space issue
      final toUserId = notificationData['toUserId'] ?? '';

      // Update the status of the current notification
      await _firestore.collection('Notifications').doc(notificationId).update({
        'status': newStatus,
      });

      // Create new notification based on the updated status
      Map<String, dynamic> newNotificationData;
      String notificationMessage = "";

      if (newStatus == 'accepted') {
        notificationMessage =
        "Asalaamu alaikum. ${requestedByName} is interested in another call. Feel free to schedule another call.";
        newNotificationData = {
          'toUserId': requestedBy,
          'message': notificationMessage,
          'status': 'Request Accepted',
          'timestamp': FieldValue.serverTimestamp(),
          'requestedBy': toUserId,
        };
      } else if (newStatus == 'denied') {
        notificationMessage =
        "${Homecontroller.userName.value} is no longer interested to continue, JazakAllahu khairyn for your time and May Allah bring you the best spouse.";
        newNotificationData = {
          'toUserId': requestedBy,
          'message': notificationMessage,
          'status': 'Request Denied',
          'timestamp': FieldValue.serverTimestamp(),
          'requestedBy': toUserId,
        };
      } else {
        return; // Exit if the status is neither 'accepted' nor 'denied'
      }

      await _firestore.collection('Notifications').add(newNotificationData);
      print("Notification sent to requester: $requestedBy");

      // ✅ Retrieve the recipient's device token
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(requestedBy)
          .get();
      String playerid = userDoc['onesignal_player_id'];

      // ✅ Send push notification if device token is available
      if (playerid != null && playerid.isNotEmpty) {
        // await NotificationService().sendPushNotification(
        //   deviceToken,
        //   "Call Request Update 📞",
        //   notificationMessage,
        // );
        print("player id = $playerid");
        await NotificationService().sendOneSignalNotification(
            playerid.toString(),
            notificationMessage,
            "Call Request Update 📞",
            "notification"
          // "A call request to you has been canceled.",
        );
        print("✅ Push notification sent successfully.");
        print("Push notification sent successfully.");
      } else {
        print("No device token found for user: $requestedBy. Push notification skipped.");
      }

      // Success Snackbar
      Get.snackbar(
        "Success",
        "Notification status updated to $newStatus",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      // Error Snackbar
      Get.snackbar(
        "Error",
        "Failed to update notification status.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      print("Error updating notification status: $e");
    }
  }


  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            backgroundColor: kPrimaryColor,
            elevation: 1,
            centerTitle: true,
            title: StreamBuilder<List<QuerySnapshot>>(
              stream: CombineLatestStream.list([
                _firestore
                    .collection('Notifications')
                    .where('toUserId', isEqualTo: userId)
                    .orderBy('timestamp', descending: true)
                    .snapshots(),
              ]),
              builder: (context, snapshot) {
                final hasNotifications = snapshot.hasData &&
                    snapshot.data!.isNotEmpty &&
                    snapshot.data!.any((qs) => qs.docs.isNotEmpty);

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Notifications',
                      style: AppTextstyle.whitemid,
                    ),
                    if (hasNotifications)
                      GestureDetector(
                        onTap: () => clearAllNotifications(), // Add a method to clear notifications
                        child: Text(
                          "Clear All",
                          style: AppTextstyle.whitemid,
                        ),
                      ),
                  ],
                );
              },
            ),
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),

          body: userId == null
              ? Center(child: CircularProgressIndicator())
              : StreamBuilder<List<QuerySnapshot>>(
            stream: CombineLatestStream.list([
              _firestore
                  .collection('Notifications')
                  .where('toUserId', isEqualTo: userId)
                  .orderBy('timestamp', descending: true)
                  .snapshots(),
            ]),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData ||
                  snapshot.data!.isEmpty ||
                  snapshot.data!
                      .every((qs) => qs.docs.isEmpty)) { // Handle empty data
                return Center(
                  child: Text(
                    'No notifications available.',
                    style: AppTextstyle.primaryMid,
                  ),
                );
              }

              final combinedNotifications = snapshot.data!
                  .expand((qs) => qs.docs)
                  .toList();

              combinedNotifications.sort((a, b) {
                final aTimestamp = (a['timestamp'] as Timestamp).toDate();
                final bTimestamp = (b['timestamp'] as Timestamp).toDate();
                return bTimestamp.compareTo(aTimestamp);
              });

              return ListView.builder(
                padding:
                EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                itemCount: combinedNotifications.length,
                itemBuilder: (context, index) {
                  final notification = combinedNotifications[index];
                  final title = notification['message'] ?? 'Notification';
                  final timestamp =
                  notification['timestamp'] as Timestamp;
                  final formattedTime =
                  DateFormat('MMM d, yyyy h:mm a')
                      .format(timestamp.toDate());
                  final notificationId = notification.id;
                  final status = notification['status'] ?? 'unknown';
                  // Retrieve the document data as a map
                  final notificationData = notification.data() as Map<String, dynamic>;

                  // Check if 'requestedBy' key exists
                  final senderid = notificationData.containsKey('requestedBy')
                      ? notificationData['requestedBy']
                      : null;

                  return _buildNotificationCardWithActions(
                    context,
                    title: title,
                    time: formattedTime,
                    notificationId: notificationId,
                    status: status,
                    senderid: senderid,
                  );
                },
              );
            },
          ),
        ),
        if (isClearing)
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.5), // Semi-transparent background
              child: Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(kPrimaryColor),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildNotificationCardWithActions(
      BuildContext context, {
        required String title,
        required String time,
        required String notificationId,
        required String status,
        String? senderid,
      }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              time,
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 8),
            if (status == 'waiting')
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      updateNotificationStatus(notificationId, 'accepted');
                    },
                    child: Text(
                      'Accept',
                      style: AppTextstyle.primarysmall16,
                    ),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      updateNotificationStatus(notificationId, 'denied');
                    },
                    child: Text(
                      'Deny',
                      style: AppTextstyle.whitemid,
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                  ),
                ],
              ),
            if (status == 'Request Accepted')
              ElevatedButton(
                onPressed: () {
                  _firestore
                      .collection('Notifications')
                      .doc(notificationId)
                      .get()
                      .then((doc) {
                    if (doc.exists) {
                      final requestedByUserId = doc['requestedBy'] ?? '';
                      Get.to(RequestUserCallView(requestedByUserId));
                    } else {
                      Get.snackbar(
                        "Error",
                        "Failed to retrieve notification details.",
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                      );
                    }
                  }).catchError((error) {
                    Get.snackbar(
                      "Error",
                      "Failed to retrieve user ID: $error",
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                  });
                },
                child: Text(
                  'Request a Call',
                  style: AppTextstyle.whitemid,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
              ),
            if (status == 'MessageWaiting')
              ElevatedButton(
                onPressed: () {
                  Get.toNamed("/user-profile-detail-screen", arguments: senderid);
                },
                child: Text(
                  'Visit Profile',
                  style: AppTextstyle.whitemid,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
              ),


          ],
        ),
      ),
    );
  }
}
