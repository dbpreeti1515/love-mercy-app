import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../session Management/sessionManagement.dart';

class AllChatScreenController extends GetxController {
  //TODO: Implement AllChatScreenController
  var callRequests = <Map<String, dynamic>>[].obs;
  var userNames = <String, String>{}.obs; // Map to store user IDs and names
  var usergender = <String, String>{}.obs; // Map to store user IDs and names
  var isLoading = true.obs; // Add loading indicator
  var loggeddInUserId = ''.obs; // Observable to store the logged-in user ID
  var loggedInUserGender = ''.obs; // Store logged-in user gender
  final sessionManager = SessionManager();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    fetchUserData(); // Fetch logged-in user data, including gender

    fetchCallRequests();

  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }


  Future<void> fetchCallRequests() async {
    isLoading.value = true;
    try {
      final sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final loggedInUserId = session['userId'];
      loggeddInUserId.value = session['userId'] ?? '';

      if (loggedInUserId == null) {
        print("Error: No logged-in user ID found in session.");
        isLoading.value = false;
        return;
      }

      // Fetch logged-in user gender
      await fetchUserName(loggedInUserId);

      // Fetch call requests where the user is the requester
      final callRequestsSnapshot = await FirebaseFirestore.instance
          .collection('callRequests')
          .where('requestedBy', isEqualTo: loggedInUserId)
          .get();

      // Fetch call requests where the user is the recipient
      final callRequestsAsRecipient = await FirebaseFirestore.instance
          .collection('callRequests')
          .where('requestedTo', isEqualTo: loggedInUserId)
          .get();

      // Combine both lists and add the document ID to each request
      callRequests.value = [
        ...callRequestsSnapshot.docs.map((doc) {
          final data = doc.data();
          data['id'] = doc.id; // Add the document ID
          return data;
        }),
        ...callRequestsAsRecipient.docs.map((doc) {
          final data = doc.data();
          data['id'] = doc.id; // Add the document ID
          return data;
        })
      ];

      // Fetch user names for each request
      for (var request in callRequests) {
        await fetchUserName(request['requestedBy']);
        await fetchUserName(request['requestedTo']);
      }
    } catch (e) {
      print("Error fetching call requests: $e");
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> fetchUserName(String userId) async {
    if (userNames.containsKey(userId)) return; // Check if both name and gender are already fetched
    try {
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(userId).get();
      if (userDoc.exists) {
        final data = userDoc.data();
        final name = data?['name'] ?? 'Unknown';
        userNames[userId] = name;   // Store name
      }
    } catch (e) {
      print("Error fetching user details for ID $userId: $e");
    }
  }
  Future<void> fetchUserData() async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];
      final userType = session['userType'];

      if (userId != null && userType != null) {
        final collection = userType == "imam" ? 'imams' : 'users';
        final userDoc = await _firestore.collection(collection).doc(userId).get();

        if (userDoc.exists) {
          final userData = userDoc.data()!;
          loggedInUserGender.value = userData['gender'] ?? 'Unknown'; // Store logged-in user’s gender
        } else {
          print("User document not found.");
        }
      } else {
        print("User ID or User Type is null.");
      }
    } catch (e) {
      print("Error fetching user data: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Use loggedInUserGender for any gender-based logic
  bool isUserFemale() {
    return loggedInUserGender.value.toLowerCase() == 'female';
  }

  void increment() => count.value++;
  final callLogs = [
    {
      "name": "Aisha Malik",
      "avatar": "assets/aisha.png",
      "time": "2 July 2024, 2:00 pm EST",
      "callStatus": "missed",
    },
    {
      "name": "Fatima Rehman & 2 Others",
      "avatar": "assets/fatima.png",
      "time": "30 June 2024, 8:00 pm EST",
      "callStatus": "answered",
    },
    {
      "name": "Fatima Ali",
      "avatar": "assets/fatima_ali.png",
      "time": "30 June 2024, 6:00 pm EST",
      "callStatus": "answered",
    },
    {
      "name": "Layla Qureshi, Imam & 2 Others",
      "avatar": "assets/layla.png",
      "time": "28 June 2024, 6:00 pm EST",
      "callStatus": "missed",
    },
  ].obs;

  final scheduledCalls = [
    {
      'name': 'Fatima Rahman',
      'role': 'You requested this call',
      'date': '2 July, 2024',
      'time': '10:00 AM - 10:30 AM EST',
      'participants': ['Fatima Rahman', 'Imam', '4 others'],
      'initial': 'F',
      'canStart': true,
    },
    {
      'name': 'Aisha Malik',
      'role': 'Aisha requested this call',
      'date': '1 July, 2024',
      'time': '03:00 PM - 04:00 PM EST',
      'participants': ['Fatima Rahman', 'Imam', '4 others'],
      'initial': 'A',
      'canStart': true,
    },
  ].obs;

  var isRecentCalls = true.obs;

  // Chat Data


}
