import 'package:get/get.dart';
import 'package:intl/intl.dart';

class EditSlotController extends GetxController {
  var selectedDate = DateTime.now().obs;
  var selectedSlots = <String>[].obs;
  var availableTimeSlots = <String>['10:00 AM EST', '11:00 AM EST', '12:00 PM EST'].obs;
  var selectedDuration = '30 Mins'.obs;
  var isTimePickerVisible = false.obs; // Boolean to control the visibility of the time picker

  var isSelected = [true, false].obs;

  // Method to update the selected date
  void updateSelectedDate(DateTime newDate) {
    selectedDate.value = newDate;
  }

  // Method to update session selection (30 or 60 mins)
  void updateSessionSelection(int index) {
    for (int i = 0; i < isSelected.length; i++) {
      isSelected[i] = i == index;
    }
  }

  // Method to remove a time slot
  void removeTimeSlot(String time) {
    availableTimeSlots.remove(time);
  }

  // Method to add a new slot
  void addNewSlot(String time) {
    availableTimeSlots.add(time);
  }

  // Method to toggle time picker visibility
  void toggleTimePickerVisibility() {
    isTimePickerVisible.value = !isTimePickerVisible.value;
  }

  // Method to update selected time
  void updateSelectedTime(DateTime time) {
    selectedDate.value = time;
  }
}
