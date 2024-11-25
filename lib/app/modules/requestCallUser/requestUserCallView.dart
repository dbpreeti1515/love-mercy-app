import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_time_picker_spinner/flutter_time_picker_spinner.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:timezone_dropdown/timezone_dropdown.dart';
import 'package:inloveandmercy/app/modules/requestCallUser/requestCallUserController.dart';

class RequestUserCallView extends StatelessWidget {
  final String userId;
  final TextEditingController dateSelect = TextEditingController();
  final TextEditingController timeSelect = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  RequestUserCallView(this.userId) {
    // Register the controller with the unique userId tag
    Get.put(RequestUserCallController(userId), tag: userId);
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    // Fetch the controller using the unique userId tag
    final controller = Get.find<RequestUserCallController>(tag: userId);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                // Delete the controller instance when navigating back
                Get.delete<RequestUserCallController>(tag: userId);
                Get.back();
              },
              icon: Icon(Icons.arrow_back_ios, color: Colors.white),
            ),
            Text('Request a Call', style: AppTextstyle.whitemid),
          ],
        ),
        backgroundColor: kPrimaryColor,
      ),
      body:Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.availabilityErrorMessage.isNotEmpty) {
          // Display the error message if availability data is missing or an error occurred
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                controller.availabilityErrorMessage.value,
                style: AppTextstyle.primaryMid,
                textAlign: TextAlign.center,
              ),
            ),
          );
        } return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(w / 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(controller),
                const SizedBox(height: 20),
                _buildDatePickerField(context),
                Obx(() {
                  return controller.showCalendar.value
                      ? _buildCalendarWidget(controller)
                      : const SizedBox.shrink();
                }),
                const SizedBox(height: 15),
                _buildTimeSlotSection(controller, w, h),
                _buildTimezoneDisplay(controller),
                const SizedBox(height: 15),
                _buildTimeSelectionField(context, controller),
                const SizedBox(height: 15),
                // _buildInviteeField(context, controller, h),
                const SizedBox(height: 30),
                _buildActionButtons(h, w, controller),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildHeader(RequestUserCallController controller) {
    return Column(
      children: [
        Center(
          child: Obx(() {
            return Text(
              'Request a call with ${controller.userName.value}',
              style: AppTextstyle.blackmid17,
            );
          }),
        ),
        const SizedBox(height: 5),
        Text(
          'Select the date, time, and duration for your call to set up a convenient time for everyone.',
          style: AppTextstyle.greysmall15,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildDatePickerField(BuildContext context) {
    return Obx(() {
      dateSelect.text = Get.find<RequestUserCallController>(tag: userId).selectedDate.value;
      return CustomTextFormField(
        hintText: "  MM/DD/YYYY",
        PrefixIcon: Icons.calendar_today,
        readOnly: true,
        onTap: () {
          Get.find<RequestUserCallController>(tag: userId).showCalendar.toggle();
        },
        controller: dateSelect,
      );
    });
  }

  Widget _buildCalendarWidget(RequestUserCallController controller) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 16),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.1),
            spreadRadius: 5,
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Obx(() {
        return TableCalendar(
          firstDay: DateTime.now(),
          lastDay: DateTime.utc(2030, 12, 31),
          focusedDay: controller.selectedDate.value.isNotEmpty
              ? DateTime.parse(controller.selectedDate.value)
              : DateTime.now(),
          selectedDayPredicate: (day) =>
              isSameDay(DateTime.tryParse(controller.selectedDate.value), day),
          enabledDayPredicate: (day) =>
              controller.availableDates.any((d) => isSameDay(d, day)),
          onDaySelected: (selectedDay, focusedDay) {
            controller.selectDate(selectedDay);
            controller.showCalendar.value = false;
          },
          calendarStyle: CalendarStyle(
            selectedDecoration: BoxDecoration(
              color: Colors.orange,
              shape: BoxShape.circle,
            ),
            todayDecoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            outsideDaysVisible: false,
          ),
          headerStyle: HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
            titleTextStyle: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          daysOfWeekStyle: const DaysOfWeekStyle(
            weekendStyle: TextStyle(
              color: Colors.grey,
            ),
          ),
          startingDayOfWeek: StartingDayOfWeek.sunday,
        );
      }),
    );
  }

  Widget _buildTimeSlotSection(
      RequestUserCallController controller, double w, double h) {
    return Obx(() {
      if (controller.availableTimeSlots.isNotEmpty) {
        return Column(
          children: [
            Container(
              width: w / 1.1,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Available timings on ${controller.selectedDate.value}:",
                    style: AppTextstyle.blacksmall,
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8.0,
                    children: controller.availableTimeSlots.map((timeSlot) {
                      return ChoiceChip(
                        label: Text(timeSlot),
                        selected: controller.selectedTimeSlot.value == timeSlot,
                        onSelected: (isSelected) {
                          if (isSelected) {
                            controller.selectTimeSlot(timeSlot);
                          }
                        },
                        selectedColor: Colors.orange,
                        backgroundColor: Colors.grey[200],
                        labelStyle: TextStyle(
                          color: controller.selectedTimeSlot.value == timeSlot
                              ? Colors.white
                              : Colors.black,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            SizedBox(height: h / 60),
          ],
        );
      }
      return const SizedBox.shrink();
    });
  }


  Widget _buildTimezoneDisplay(RequestUserCallController controller) {
    return Obx(() {
      return Text(
        "Timezone: ${controller.availableTimeZone.value}",
        style: AppTextstyle.blacksmall,
      );
    });
  }

  Widget _buildTimeSelectionField(
      BuildContext context, RequestUserCallController controller) {
    return Column(
      children: [
        Obx(() {
          timeSelect.text = controller.selectedTimeSlot.value;
          return CustomTextFormField(
            hintText: "Select time",
            PrefixIcon: Icons.access_time,
            readOnly: true,
            onTap: () {
              // controller.isTimePickerVisible.value = true;
            },
            controller: timeSelect,
          );
        }),
        Obx(() {
          return controller.isTimePickerVisible.value
              ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: TimePickerSpinner(
              is24HourMode: false,
              normalTextStyle: AppTextstyle.blackmid,
              highlightedTextStyle: AppTextstyle.primaryMidsmall,
              spacing: MediaQuery.of(context).size.width / 4,
              itemHeight: 60,
              isForce2Digits: true,
              onTimeChange: (time) {
                controller.updateSelectedTime(time);
                timeSelect.text = DateFormat.jm().format(time);
              },
            ),
          )
              : const SizedBox.shrink();
        }),
        Obx(() {
          return controller.isTimePickerVisible.value
              ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ElevatedButton(
              onPressed: () {
                controller.isTimePickerVisible.value = false;
              },
              child: const Text('Done'),
            ),
          )
              : const SizedBox.shrink();
        }),
      ],
    );
  }

  Widget _buildInviteeField(
      BuildContext context, RequestUserCallController controller, double h) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  hintText: "Add Invitee",
                  suffixIcon: IconButton(
                    icon: Icon(Icons.add, color: kbuttionColour),
                    onPressed: () {
                      if (_isValidEmail(emailController.text)) {
                        controller.addEmail(emailController.text);
                        emailController.clear();
                      } else {
                        Get.snackbar(
                          "Invalid Email",
                          "Please enter a valid email address",
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                      }
                    },
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: kbuttionColour),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: kbuttionColour, width: 2),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: h / 80),
        Obx(
              () => Wrap(
            alignment: WrapAlignment.start,
            spacing: 10.0,
            runSpacing: 10.0,
            children: controller.emails
                .map(
                  (email) => Container(
                height: h / 22,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.orange),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      email,
                      style: TextStyle(fontSize: 12),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.red, size: 12),
                      onPressed: () {
                        controller.removeEmail(email);
                      },
                    ),
                  ],
                ),
              ),
            )
                .toList(),
          ),
        ),
      ],
    );
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    return emailRegex.hasMatch(email);
  }

  Widget _buildActionButtons(
      double h, double w, RequestUserCallController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildCancelButton(h, w),
        _buildRequestCallButton(h, w, controller),
      ],
    );
  }

  Widget _buildCancelButton(double h, double w) {
    return GestureDetector(
      onTap: () {
        Get.delete<RequestUserCallController>(tag: userId);
        Get.back();
      },
      child: Container(
        height: h / 17,
        width: w / 2.6,
        decoration: BoxDecoration(
          border: Border.all(color: kPrimaryColor),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(child: Text("Cancel", style: AppTextstyle.primaryMid)),
      ),
    );
  }

  Widget _buildRequestCallButton(
      double h, double w, RequestUserCallController controller) {
    return CustomButton(
      text: "Request a Call",
      onTap: () {
        if (controller.selectedTimeSlot.value.isNotEmpty) {
          controller.requestCall();
          print('Requesting a call for ${controller.selectedTimeSlot.value}');
        } else {
          print('No time slot selected');
        }
      },
      height: h / 17,
      width: w / 2.6,
      textStyle: AppTextstyle.whitemid,
    );
  }
}
