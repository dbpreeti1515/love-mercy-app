import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ImmamMeetingsController extends GetxController {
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

  var isRecentCalls = true.obs; // State to toggle between recent calls and call requests
}
