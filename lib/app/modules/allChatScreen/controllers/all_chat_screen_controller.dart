import 'package:get/get.dart';

class AllChatScreenController extends GetxController {
  //TODO: Implement AllChatScreenController

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;

  // Chat Data
  final recentChats = [
    {
      "name": "Fatima Rehman",
      "message": "Alsalamolaikon I am interested to talk to",
      "avatar": "assets/fatima.png",
      "time": "2:00 pm EST",
      "verified": true,
    },
    {
      "name": "Aisha Malik",
      "message": "Hi! I am good. How about you?",
      "avatar": "assets/aisha.png",
      "time": "1:30 pm EST",
      "verified": true,
    },
    {
      "name": "Fatima Ali",
      "message": "I am an educator, wbu?",
      "avatar": "assets/fatima_ali.png",
      "time": "1:00 pm EST",
      "verified": true,
    },
    {
      "name": "Layla Qureshi",
      "message": "Hi....",
      "avatar": "assets/layla.png",
      "time": "12:45 pm EST",
      "verified": true,
    },
    {
      "name": "Aisha Rajak",
      "message": "What are you doing, wbu?",
      "avatar": "assets/fatima_ali.png",
      "time": "1:00 pm EST",
      "verified": true,
    },
    {
      "name": "Layla Qureshi",
      "message": "Hi....",
      "avatar": "assets/layla.png",
      "time": "12:45 pm EST",
      "verified": true,
    },
    {
      "name": "Fatima Ali",
      "message": "I am an educator, wbu?",
      "avatar": "assets/fatima_ali.png",
      "time": "1:00 pm EST",
      "verified": true,
    },
    {
      "name": "Layla Qureshi",
      "message": "Hi....",
      "avatar": "assets/layla.png",
      "time": "12:45 pm EST",
      "verified": true,
    },
    {
      "name": "Fatima Ali",
      "message": "I am an educator, wbu?",
      "avatar": "assets/fatima_ali.png",
      "time": "1:00 pm EST",
      "verified": true,
    },
    {
      "name": "Layla Qureshi",
      "message": "Hi....",
      "avatar": "assets/layla.png",
      "time": "12:45 pm EST",
      "verified": true,
    }
  ].obs;

  // Call Data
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
    }
  ].obs;

}
