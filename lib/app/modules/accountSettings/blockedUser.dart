import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../utils/AppColour.dart';

class BlockedUser extends StatefulWidget {
  const BlockedUser({super.key});

  @override
  State<BlockedUser> createState() => _BlockedUserState();
}

class _BlockedUserState extends State<BlockedUser> {
  List<String> blockedUserIds = [];
  Map<String, String> blockedUserNames = {}; // Map to store user names based on user IDs
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchBlockedUsers();
  }

  // Fetch the logged-in user's ID
  String getLoggedInUserId() {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      return user.uid;
    } else {
      throw Exception("User not logged in");
    }
  }

  // Fetch blocked users from Firestore
  Future<void> fetchBlockedUsers() async {
    try {
      String loggedInUserId = getLoggedInUserId(); // Get logged-in user ID dynamically

      DocumentSnapshot loggedInUserDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(loggedInUserId)
          .get();

      if (loggedInUserDoc.exists) {
        List<dynamic> blockedUsers = loggedInUserDoc['blockedUsers'] ?? [];
        setState(() {
          blockedUserIds = List<String>.from(blockedUsers);
        });

        // Fetch the names of blocked users
        for (String userId in blockedUserIds) {
          DocumentSnapshot userDoc = await FirebaseFirestore.instance
              .collection('users')
              .doc(userId)
              .get();

          if (userDoc.exists) {
            setState(() {
              blockedUserNames[userId] = userDoc['name'] ?? 'Unknown User';
            });
          }
        }
      }
    } catch (e) {
      print("Error fetching blocked users: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  // Unblock a user
  // Unblock a user
  Future<void> unblockUser(String userId) async {
    try {
      String loggedInUserId = getLoggedInUserId(); // Get logged-in user ID dynamically

      DocumentReference loggedInUserRef = FirebaseFirestore.instance
          .collection('users')
          .doc(loggedInUserId);

      // Firestore batch operation to remove the user from blockedUsers
      WriteBatch batch = FirebaseFirestore.instance.batch();

      // Remove the blocked user from logged-in user's blockedUsers array
      batch.update(loggedInUserRef, {
        'blockedUsers': FieldValue.arrayRemove([userId]),
      });

      DocumentReference blockedUserRef = FirebaseFirestore.instance
          .collection('users')
          .doc(userId);

      // Remove the logged-in user from blocked user's blockedByUsers array
      batch.update(blockedUserRef, {
        'blockedByUsers': FieldValue.arrayRemove([loggedInUserId]),
      });

      // Commit the batch operation to Firestore
      await batch.commit();

      // Remove from the local list
      setState(() {
        blockedUserIds.remove(userId);
        blockedUserNames.remove(userId);
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('User unblocked successfully!'),
        ),
      );
    } catch (e) {
      print("Error unblocking user: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to unblock user.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: false,
        backgroundColor: kPrimaryColor, // Purple background color as in the screenshot
        title: const Text(
          'Blocked User',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Get.back(); // Go back on arrow click
          },
        ),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : blockedUserIds.isEmpty
          ? Center(child: Text('No blocked users'))
          : ListView.builder(
        itemCount: blockedUserIds.length,
        itemBuilder: (context, index) {
          String userId = blockedUserIds[index];
          String userName = blockedUserNames[userId] ?? 'Loading...';

          return ListTile(
            title: Text(userName),
            trailing: IconButton(
              icon: Icon(Icons.remove),
              onPressed: () => _showUnblockDialog(userId, userName),
            ),
          );
        },
      ),
    );
  }

  // Show unblock confirmation dialog
  void _showUnblockDialog(String userId, String userName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Unblock User'),
          content: Text('Are you sure you want to unblock $userName?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                unblockUser(userId);
                Navigator.of(context).pop();
              },
              child: Text('Unblock'),
            ),
          ],
        );
      },
    );
  }
}
