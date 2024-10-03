import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get.dart';

class ImmamAvailabiltyController extends GetxController {
  var selectedSession = '60 Minute Session'.obs; // Make it reactive using `.obs`

  // Method to update the selected session
  void updateSelectedSession(String newValue) {
    selectedSession.value = newValue;
  }
}
