import 'package:get/get.dart';

class ImmamHomeController extends GetxController {
  // You can add methods to handle start and cancel call actions, fetch appointments, etc.

  @override
  var scheduledCalls = [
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
  void onInit() {
    super.onInit();
    // Fetch initial data if needed
  }
}
