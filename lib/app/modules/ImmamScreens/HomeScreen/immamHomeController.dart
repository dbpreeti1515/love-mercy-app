import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../session_Management/sessionManagement.dart';

class ImmamHomeController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final RxString loggedInImmamName = ''.obs;
  final RxString loggedInImmamAddress = ''.obs;
  final RxString loggedInImmamId = ''.obs;
  final RxString loggedInImmamProfilePic = ''.obs;
  var isLoading = true.obs;
  var scheduledCalls = <Map<String, dynamic>>[].obs;

  // Observable list to hold availability slot data
  var availabilitySlots = <Map<String, dynamic>>[].obs;
  // Separate lists for each session type
  var selectedSession = '30 Minute Session'.obs;
  var loggedInUserName = ''.obs; // Store logged-in user gender
  var loggedInUserid = ''.obs; // Store logged-in user gender
  final sessionManager = SessionManager();
  var thirtyMinConsultations = <Map<String, dynamic>>[].obs;
  var fiftyMinConsultations = <Map<String, dynamic>>[].obs;
  var waliConsultations = <Map<String, dynamic>>[].obs;
  // Fetch scheduled calls from Firebase
  // Listen for real-time updates to scheduled calls
  // void listenToScheduledCalls() {
  //   isLoading.value = true;
  //   try {
  //     final sessionManager = SessionManager();
  //     sessionManager.getUserSession().then((session) {
  //       final userId = session['userId'];
  //
  //       if (userId != null) {
  //         _firestore
  //             .collection('ScheduledCalls')
  //             .where('scheduledById', isEqualTo: userId)
  //             .snapshots()
  //             .listen((snapshot) {
  //           final List<Map<String, dynamic>> userScheduledCalls = snapshot.docs.map((doc) {
  //             final data = doc.data();
  //             data['id'] = doc.id; // Add document ID
  //             return data;
  //           }).toList();
  //
  //           _firestore
  //               .collection('ScheduledCalls')
  //               .where('requestedById', isEqualTo: userId)
  //               .snapshots()
  //               .listen((requestedSnapshot) {
  //             final List<Map<String, dynamic>> requestedCalls = requestedSnapshot.docs.map((doc) {
  //               final data = doc.data();
  //               data['id'] = doc.id; // Add document ID
  //               return data;
  //             }).toList();
  //
  //             _firestore
  //                 .collection('ScheduledCalls')
  //                 .where('ImamID', isEqualTo: userId)
  //                 .snapshots()
  //                 .listen((imamSnapshot) {
  //               final List<Map<String, dynamic>> imamCalls = imamSnapshot.docs.map((doc) {
  //                 final data = doc.data();
  //                 data['id'] = doc.id; // Add document ID
  //                 return data;
  //               }).toList();
  //
  //               // Combine all results and update the observable list
  //               scheduledCalls.assignAll([...userScheduledCalls, ...requestedCalls, ...imamCalls]);
  //             });
  //           });
  //         });
  //       }
  //     });
  //   } catch (e) {
  //     print("Error listening to scheduled calls: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  Future<void> fetchUserData() async {
    try {
      // Fetch session data
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      String? userType = session['userType']; // Initial userType from session

      if (userId == null || userId.isEmpty) {
        print("User ID is missing or invalid.");
        return;
      }

      print("Fetching data for userId: $userId");

      // If userType is null, determine dynamically from collections
      if (userType == null || userType.isEmpty) {
        // Check the `users` collection
        final userDoc = await _firestore.collection('users').doc(userId).get();
        if (userDoc.exists) {
          userType = 'User';
        } else {
          // Check the `imams` collection
          final imamDoc = await _firestore.collection('imams').doc(userId).get();
          if (imamDoc.exists) {
            userType = 'Imam';
          }
        }
      }

      if (userType == null) {
        print("Unable to determine userType for userId: $userId");
        return;
      }

      print("User type determined as: $userType");

      // Fetch user data from the appropriate collection
      final collection = userType == "Imam" ? 'imams' : 'users';
      final userDoc = await _firestore.collection(collection).doc(userId).get();

      if (userDoc.exists) {
        final userData = userDoc.data()!;
        print("Fetched data from $collection collection:");
        print(userData);

        loggedInUserid.value = userId;
        loggedInUserName.value = userData['name'] ?? 'Unknown';

        // Example: Print specific fields
        print("Name: ${userData['name']}");
        print("Gender: ${userData['gender']}");
        print("Location: ${userData['location']}");
        print("Email: ${userData['email']}");
      } else {
        print("No document found in $collection for userId: $userId");
      }
    } catch (e) {
      print("Error fetching user data: $e");
    } finally {
      isLoading.value = false;
    }
  }


  // Method to update selected session
  void updateSelectedSession(String session) {
    selectedSession.value = session;
  }
  Future<void> fetchLoggedInUserData() async {
    try {
      final SessionManager sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId != null) {
        final userDoc = await _firestore.collection('imams').doc(userId).get();
        if (userDoc.exists) {
          final data = userDoc.data();
          if (data != null) {
            loggedInImmamName.value = data['name'] ?? '';
            loggedInImmamAddress.value = data['location'] ?? '';
            loggedInImmamId.value = session['userId'] ?? '';
            loggedInImmamProfilePic.value = data['profileImageUrl'] ?? '';

            if (data.containsKey('availability_slots') && data['availability_slots'] is List) {
              availabilitySlots.value = List<Map<String, dynamic>>.from(data['availability_slots']);

              // Separate slots based on duration and service type
              thirtyMinConsultations.value = availabilitySlots.where((slot) =>
              slot['duration'] == 30 && slot['serviceType'] == 'Premarital Consultation'
              ).toList();

              fiftyMinConsultations.value = availabilitySlots.where((slot) =>
              slot['duration'] == 50 && slot['serviceType'] == 'Premarital Consultation'
              ).toList();

              waliConsultations.value = availabilitySlots.where((slot) =>
              slot['serviceType'] == 'Wali'
              ).toList();
            }
          }
        }
      }
    } catch (e) {
      print("Error fetching logged-in user data: $e");
    } finally {
      isLoading.value = false;
    }
  }
  /// Clean up past availability slots from Firebase
  Future<void> cleanUpPastAvailability() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId != null) {
        final userDocRef = _firestore.collection('imams').doc(userId);
        final userDoc = await userDocRef.get();

        if (userDoc.exists) {
          final data = userDoc.data();
          if (data != null && data.containsKey('availability_slots') && data['availability_slots'] is List) {
            List<Map<String, dynamic>> updatedSlots = [];

            final now = DateTime.now();
            final today = DateTime(now.year, now.month, now.day); // Get current date without time

            for (var slot in List<Map<String, dynamic>>.from(data['availability_slots'])) {
              if (slot.containsKey('dateTime')) {
                final slotDateTime = (slot['dateTime'] as Timestamp).toDate();
                final slotDate = DateTime(slotDateTime.year, slotDateTime.month, slotDateTime.day); // Get slot date without time

                // Keep slots if they are today or in the future
                if (slotDate.isAfter(today) || slotDate.isAtSameMomentAs(today)) {
                  updatedSlots.add(slot);
                }
              }
            }

            // Update Firestore document with filtered slots
            await userDocRef.update({'availability_slots': updatedSlots});
            print("Past availability slots removed successfully.");
          }
        }
      }
    } catch (e) {
      print("Error cleaning up past availability slots: $e");
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchLoggedInUserData();
    // listenToScheduledCalls();
    listenToScheduledCalls();
    listenToImamCalls();
    listenForMeetingDeletions();
    cleanUpPastAvailability();
    fetchUserData();
    // reloadData();
  }
  Future<void> reloadData() async {
    isLoading.value = true;
    await  fetchLoggedInUserData();// Reload all data

    isLoading.value = false;
  }
  // Listen to real-time updates for both Scheduled and Imam Calls
  void listenToScheduledCalls() {
    _listenToCalls('ScheduledCalls');
  }

  void listenToImamCalls() {
    _listenToCalls('ImamCalls');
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

  void listenForMeetingDeletions() {
    _listenForDeletions('ScheduledCalls');
    _listenForDeletions('ImamCalls');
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
  @override
  void onReady() {
    super.onReady();
    fetchLoggedInUserData(); // Refresh data when the page is fully ready
  }

}
