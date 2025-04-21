import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:intl/intl.dart';
import 'package:rxdart/rxdart.dart';

import '../../../utils/appStyle.dart';
import '../../requestCallUser/requestUserCallView.dart';
import '../../session_Management/sessionManagement.dart';
class ImmamnotificationScreen extends StatefulWidget {
  const ImmamnotificationScreen({super.key});

  @override
  State<ImmamnotificationScreen> createState() => _ImmamnotificationScreenState();
}

class _ImmamnotificationScreenState extends State<ImmamnotificationScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final SessionManager _sessionManager = SessionManager();

  String? userId; // User ID of the logged-in user
  bool isClearing = false; // To track clearing state

  @override
  void initState() {
    super.initState();
    fetchUserId(); // Fetch user ID from session on screen load
  }

  Future<void> fetchUserId() async {
    final session = await _sessionManager.getUserSession();
    setState(() {
      userId = session['userId'];
    });
  }
  Future<void> clearAllNotifications() async {
    if (userId == null) return;

    setState(() {
      isClearing = true; // Show loading indicator
    });

    try {
      // Fetch all notifications for the user
      final querySnapshot = await _firestore
          .collection('Notifications')
          .where('toUserId', isEqualTo: userId)
          .get();

      // Delete all notifications
      for (var doc in querySnapshot.docs) {
        await _firestore.collection('Notifications').doc(doc.id).delete();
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
    } finally {
      setState(() {
        isClearing = false; // Hide loading indicator
      });
    }
  }


  Future<void> updateNotificationStatus(
      String notificationId, String newStatus) async {
    try {
      // Fetch the existing notification to retrieve details
      final notificationSnapshot = await _firestore
          .collection('Notifications')
          .doc(notificationId)
          .get();

      if (!notificationSnapshot.exists) {
        print("Notification not found: $notificationId");
        return;
      }

      final notificationData = notificationSnapshot.data()!;
      final requestedBy = notificationData['byUserId'] ?? '';
      final requestedByName = notificationData['RequestSentToUsername '] ?? '';
      final toUserId = notificationData['toUserId'] ?? '';

      // Update the current notification's status
      await _firestore.collection('Notifications').doc(notificationId).update({
        'status': newStatus,
      });

      // If the request is accepted, send a new notification to the requester
      if (newStatus == 'accepted') {
        print(requestedByName +"rererererereerere");
        final newNotificationData = {
          'toUserId': requestedBy, // Notify the requester
          'message': "Your reconnect request to ${requestedByName} has been accepted.",
          'status': 'Request Accepted',
          'timestamp': FieldValue.serverTimestamp(),
          'requestedBy': toUserId, // The user who accepted the request
        };

        await _firestore.collection('Notifications').add(newNotificationData);
        print("Notification sent to requester (User A): $requestedBy");
      }

      Get.snackbar(
        "Success",
        "Notification status updated to $newStatus",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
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
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        elevation: 1,
        // centerTitle: true,
        title: Text(
          'Notifications',
          style: AppTextstyle.whitesmall,
        ),
        actions: [
          isClearing
              ? Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              ),
            ),
          )
              : IconButton(
            icon: Icon(Icons.delete, color: Colors.white),
            onPressed: clearAllNotifications,
            tooltip: "Clear All Notifications",
          ),
        ],
      ),
      body: userId == null
          ? Center(child: CircularProgressIndicator()) // Show loading until userId is available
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

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                'No notifications available.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            );
          }

          // Combine notifications
          final combinedNotifications = snapshot.data!
              .expand((qs) => qs.docs) // Flatten the list of query snapshots
              .toList();

          if (combinedNotifications.isEmpty) {
            return Center(
              child: Text(
                'No notifications available.',
                style: AppTextstyle.primarysmall
              ),
            );
          }

          // Sort notifications by timestamp
          combinedNotifications.sort((a, b) {
            final aTimestamp = (a['timestamp'] as Timestamp).toDate();
            final bTimestamp = (b['timestamp'] as Timestamp).toDate();
            return bTimestamp.compareTo(aTimestamp); // Descending order
          });

          return ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            itemCount: combinedNotifications.length,
            itemBuilder: (context, index) {
              final notification = combinedNotifications[index];
              final title = notification['message'] ?? 'Notification';
              final timestamp = notification['timestamp'] as Timestamp;
              final formattedTime = DateFormat('MMM d, yyyy h:mm a')
                  .format(timestamp.toDate());
              final notificationId = notification.id;
              final status = notification['status'] ?? 'unknown';

              return _buildNotificationCardWithActions(
                context,
                title: title,
                time: formattedTime,
                notificationId: notificationId,
                status: status,
              );
            },
          );
        },
      ),

    );
  }
  Widget _buildNotificationCardWithActions(
      BuildContext context, {
        required String title,
        required String time,
        required String notificationId,
        required String status,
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
            if (status == 'waiting') // Show actions for 'waiting' status
              Row(
                children: [
                  // CustomButton(text: "Accept", onTap: (){}, height: h/20, width: w/5, textStyle: AppTextstyle.wh)
                  ElevatedButton(
                    onPressed: () {
                      updateNotificationStatus(notificationId, 'accepted');
                    },
                    child: Text('Accept',style: AppTextstyle.primarysmall16,),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      updateNotificationStatus(notificationId, 'denied');
                    },
                    child: Text('Deny',style: AppTextstyle.whitemid,),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                  ),
                ],
              ),
            if (status == 'Request Accepted') // Show button for 'accepted' notifications
              ElevatedButton(
                onPressed: () {
                  // Retrieve the user ID of the person who accepted the request
                  _firestore.collection('Notifications').doc(notificationId).get().then((doc) {
                    if (doc.exists) {
                      final requestedByUserId = doc['requestedBy'] ?? '';
                      print(requestedByUserId +"    userIDDDD");
                      // Redirect to Call Request Screen with user ID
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
                child: Text('Request a Call',style: AppTextstyle.whitemid,),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
              ),
            if(status == "MessageWaiting")
              Row(
                children: [
                  // CustomButton(text: "Accept", onTap: (){}, height: h/20, width: w/5, textStyle: AppTextstyle.wh)
                  ElevatedButton(
                    onPressed: () {
                      updateNotificationStatus(notificationId, 'accepted');
                    },
                    child: Text('Accept',style: AppTextstyle.primarysmall,),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      // updateNotificationStatus(notificationId, 'denied');
                    },
                    child: Text('Deny',style: AppTextstyle.whitemid,),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                  ),
                ],
              ),

          ],
        ),
      ),
    );
  }
}
