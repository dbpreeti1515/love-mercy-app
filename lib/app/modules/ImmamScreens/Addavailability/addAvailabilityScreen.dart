import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_time_picker_spinner/flutter_time_picker_spinner.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:timezone_dropdown/timezone_dropdown.dart';
import '../../../utils/AppColour.dart';
import '../../../utils/AppWidgets.dart';
import '../../../utils/appStyle.dart';
import '../../session_Management/sessionManagement.dart';
import '../../waliCall/needaWali.dart';

class AddAvailabilityScreen extends GetView<AddAvailabilityController> {
  @override
  final AddAvailabilityController controller = Get.put(AddAvailabilityController());
  final TextEditingController timeController = TextEditingController(); // Controller for adding time slot

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("Add Availability", style: AppTextstyle.whitelarge),
        backgroundColor: kPrimaryColor,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios),
          color: Colors.white,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(h / 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: h / 20),
              Text(
                "Set your availability for 'Need a Wali' and 'Premarital Consultation' sessions. Select the time slots when you are available for each type of consultation.",
                style: AppTextstyle.greysmall,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: h / 40),
              Text("Select Your Service:", style: AppTextstyle.black17normal),
              Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Checkbox(
                    value: controller.premaritalConsultation.value,
                    onChanged: (value) {
                      controller.togglePremaritalConsultation(value);
                      if (value == true) {
                        controller.toggleWaliService(false);
                      }
                    },
                  ),
                  Text("Premarital Consultations", style: AppTextstyle.blacksmall),
                  SizedBox(width: w / 40),
                  Checkbox(
                    value: controller.waliService.value,
                    onChanged: (value) {
                      controller.toggleWaliService(value);
                      if (value == true) {
                        controller.togglePremaritalConsultation(false);
                      }
                    },
                  ),
                  Text("Wali", style: AppTextstyle.blacksmall),
                ],
              )),
              SizedBox(height: h / 30),

              Obx(() => (controller.premaritalConsultation.value || controller.waliService.value)
                  ? buildSlotForm(context, h, w)
                  : SizedBox.shrink()),

              SizedBox(height: h / 30),

              // Show loading indicator if saving is in progress
              Obx(() => controller.isSaving.value
                  ? Center(child: CircularProgressIndicator())
                  : SizedBox.shrink()),

              // List of added slots in container format
              Obx(() {
                return Column(
                  children: controller.selectedSlots.map((slot) {
                    return Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.orange),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              "${DateFormat('dd MMM yyyy | hh:mm a').format(slot.dateTime)} | ${slot.duration} Mins | ${slot.timeZone}",
                              style: AppTextstyle.blackmid,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              controller.removeSlot(slot);
                            },
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSlotForm(BuildContext context, double h, double w) {
    return Obx(
          () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Select your available slots:", style: AppTextstyle.black17normal),
          ToggleButtons(
            isSelected: controller.isSelected.value,
            onPressed: (int index) {
              controller.updateDuration(index);
            },
            borderColor: Colors.grey,
            selectedBorderColor: kbuttionColour,
            selectedColor: Colors.white,
            fillColor: kbuttionColour,
            borderRadius: BorderRadius.circular(10),
            constraints: BoxConstraints(
              minHeight: 40,
              minWidth: w / 2.4,
            ),
            children: [
              Text("30 Mins", style: TextStyle(fontSize: 16)),
              Text("50 Mins", style: TextStyle(fontSize: 16)),
            ],
          ),
          SizedBox(height: h / 30),
          // Date Picker Section
          AppTextNunito(text: "Select Date:", style: AppTextstyle.blackmid),
          GestureDetector(
            onTap: controller.toggleDatePickerVisibility,
            child: AbsorbPointer(
              child: CustomTextFormField(
                controller: controller.dateController,
                hintText: "Select Date",
                errorText: controller.dateError.value ? 'Please select a date' : null,
              ),
            ),
          ),
          Obx(() {
            if (controller.isDatePickerVisible.value) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: w / 20),
                child: CalendarWidget(
                  onDateSelected: (selectedDate, _) {
                    controller.updateSelectedDate(selectedDate);
                    controller.toggleDatePickerVisibility();
                  },
                ),
              );
            }
            return SizedBox.shrink();
          }),
          SizedBox(height: h / 30),
          // Time Picker Section
          AppTextNunito(text: "Select Time:", style: AppTextstyle.blackmid),
          GestureDetector(
            onTap: controller.toggleTimePickerVisibility,
            child: AbsorbPointer(
              child: CustomTextFormField(
                controller: controller.timeController,
                hintText: "Select Time",
                errorText: controller.timeError.value ? 'Please select a time' : null,
              ),
            ),
          ),
          Obx(() {
            if (controller.isTimePickerVisible.value) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: TimePickerSpinner(
                  is24HourMode: false,
                  normalTextStyle: AppTextstyle.blackmid,
                  highlightedTextStyle: AppTextstyle.primaryMidsmall,
                  spacing: w / 4,
                  itemHeight: 60,
                  isForce2Digits: true,
                  onTimeChange: (time) {
                    controller.updateSelectedTime(time);
                    controller.timeController.text = DateFormat.jm().format(time);
                  },
                ),
              );
            }
            return SizedBox.shrink();
          }),
          SizedBox(height: h / 30),
          AppTextNunito(text: "Select Time Zone:", style: AppTextstyle.blackmid),

          _buildTimezoneDropdown(),
          SizedBox(height: h / 30),

          // Add Slot Button
          Center(
            child: CustomButton(
              height: h / 15,
              width: w / 2.4,
              onTap: controller.addTimeSlot,
              text: "Add Slot",
              textStyle: AppTextstyle.whitemid,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildTimezoneDropdown() {
    return Row(
      children: [
        Expanded(
          child: TimezoneDropdown(
            hintText: 'Select Timezone',
            // inputLineColor: Colors.orange,
            onTimezoneSelected: (String timeZone) {
              controller.selectedTimeZone.value = timeZone;
            },
          ),
        )
      ],
    );
  }

}





class AddAvailabilityController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  var isSaving = false.obs; // Track the saving state
  var premaritalConsultation = false.obs;
  var waliService = false.obs;
  var selectedSlots = <Slot>[].obs;
  var selectedDuration = 30.obs;
  var selectedTimeZone = 'EST'.obs;
  var isTimePickerVisible = false.obs;
  var isSlotFormVisible = true.obs;
  var selectedDate = DateTime.now().obs;
  var dateError = false.obs;
  var timeError = false.obs;

  var dateController = TextEditingController();
  var timeController = TextEditingController();
  var isDatePickerVisible = false.obs;
  // List<bool> isSelected = [true, false].obs;
  var isSelected = RxList<bool>([true, false]); // Reactive List
  void togglePremaritalConsultation(bool? value) {
    premaritalConsultation(value ?? false);
  }

  void toggleWaliService(bool? value) {
    waliService(value ?? false);
  }

  void updateDuration(int index) {
    // Ensure only one button is selected at a time
    isSelected.value = List<bool>.generate(
      isSelected.length,
          (i) => i == index,
    );
    selectedDuration.value = index == 0 ? 30 : 50; // Update duration
  }
  void toggleDatePickerVisibility() {
    isDatePickerVisible.value = !isDatePickerVisible.value;
  }

  void toggleTimePickerVisibility() {
    isTimePickerVisible.value = !isTimePickerVisible.value;
  }
  void updateSelectedTime(DateTime time) {
    selectedDate.value = time; // Update the observable selectedDate
    timeController.text = DateFormat.jm().format(time); // Set the selected time in the text field
    print("Time selected and set: ${timeController.text}");  }


  void updateSelectedDate(DateTime newDate) {
    selectedDate.value = newDate;
    dateController.text = DateFormat('dd MMM yyyy').format(newDate); // Save the selected date
    dateError.value = false; // Clear error when a date is selected
  }
  void clearFields() {
    timeController.clear();
    // updateSelectedTime.
    dateController.clear();
    selectedTimeZone.value = 'EST';
    selectedDuration.value = 30;
    premaritalConsultation.value = false;
    waliService.value = false;
    isSelected[0] = true;
    isSelected[1] = false;
    isTimePickerVisible.value = false;
    isDatePickerVisible.value = false;
    dateError.value = false;
    timeError.value = false;
    print("All fields and controllers have been cleared.");
  }


  void addTimeSlot() async {
    print("addTimeSlot called");
    print("Selected time: ${timeController.text}"); // Log selected time for confirmation

    dateError.value = dateController.text.isEmpty;
    timeError.value = timeController.text.isEmpty;

    if (!dateError.value && !timeError.value) {
      isSaving.value = true;
      try {
        print("Parsing date and time...");
        DateTime selectedDate = DateFormat('dd MMM yyyy').parse(dateController.text);
        DateTime selectedTime = DateFormat.jm().parse(timeController.text);
        DateTime selectedDateTime = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          selectedTime.hour,
          selectedTime.minute,
        );

        Slot newSlot = Slot(
          dateTime: selectedDateTime,
          duration: selectedDuration.value,
          timeZone: selectedTimeZone.value,
          serviceType: premaritalConsultation.value ? 'Premarital Consultation' : 'Wali',
          createdAt: DateTime.now(), // Use DateTime.now() here
        );

        print("Saving slot to Firebase...");
        await saveSlotToFirebase(newSlot);
        selectedSlots.add(newSlot);
        clearFields();

        Get.snackbar('Success', 'Slot added Successfully',backgroundColor: Colors.green,colorText: Colors.white);
      } catch (e) {
        print("Error in addTimeSlot: $e");
        Get.snackbar('Error', 'Invalid date or time format',backgroundColor: Colors.red,colorText: Colors.white);
      } finally {
        isSaving.value = false;
      }
    } else {
      print("Date or time error: dateError=${dateError.value}, timeError=${timeError.value}");
    }
  }

  Future<void> saveSlotToFirebase(Slot slot) async {
    try {
      final SessionManager sessionManager = SessionManager();
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId == null || userId.isEmpty) {
        print("Error: Imam ID is null or empty");
        Get.snackbar('Error', 'Failed to retrieve Imam ID');
        return;
      }

      print("Imam ID: $userId");

      final slotData = {
        'dateTime': slot.dateTime,
        'duration': slot.duration,
        'timeZone': slot.timeZone,
        'serviceType': slot.serviceType,
        'createdAt': slot.createdAt, // Use the pre-set DateTime createdAt
      };

      await firestore
          .collection('imams')
          .doc(userId)
          .update({
        'availability_slots': FieldValue.arrayUnion([slotData]) // Add new slot to array
      })
          .then((_) => print("Slot added to Imam's availability_slots array"))
          .catchError((e) => print("Error updating slots: $e"));

    } catch (e) {
      print("Error adding slot: $e");
      Get.snackbar('Error', 'Failed to add slot to Firebase');
    }
  }

  void removeSlot(Slot slot) async {
    final SessionManager sessionManager = SessionManager();
    final session = await sessionManager.getUserSession();
    final userId = session['userId'];

    if (userId == null || userId.isEmpty) {
      print("Error: Imam ID is null or empty");
      Get.snackbar('Error', 'Failed to retrieve Imam ID');
      return;
    }

    // Define the slot data to remove
    final slotData = {
      'dateTime': slot.dateTime,
      'duration': slot.duration,
      'timeZone': slot.timeZone,
      'serviceType': premaritalConsultation.value ? 'Premarital Consultation' : 'Wali',
    };

    // Remove the slot data from 'availability_slots' array
    await firestore
        .collection('imams')
        .doc(userId)
        .update({
      'availability_slots': FieldValue.arrayRemove([slotData]) // Remove the slot from the array
    })
        .then((_) => print("Slot removed from Imam's availability_slots array"))
        .catchError((e) => print("Error removing slot: $e"));
  }
}class Slot {
  DateTime dateTime;
  int duration;
  String timeZone;
  String serviceType;
  DateTime createdAt; // Directly store the creation timestamp

  Slot({
    required this.dateTime,
    required this.duration,
    required this.timeZone,
    required this.serviceType,
    required this.createdAt,
  });
}

