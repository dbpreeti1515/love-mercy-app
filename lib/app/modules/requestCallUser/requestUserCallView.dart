import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/requestCallUser/requestCallUserController.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

class RequestUserCallView extends GetView<RequestUserCallController> {
  final RequestUserCallController controller = Get.put(RequestUserCallController());
  final TextEditingController dateSelect = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back_ios, color: Colors.white)),
            Text('Request a Call', style: AppTextstyle.whitemid),
          ],
        ),
        backgroundColor: kPrimaryColor,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: AppTextNunito(
                text: 'Request a call with Fatima Rahman',
                style: AppTextstyle.blackmid17,
              ),
            ),
            SizedBox(height: 5),
            Container(
              alignment: Alignment.center,
              child: AppTextNunito(
                text: 'Select the date, time, and duration for your call to set up a convenient time for everyone.',
                style: AppTextstyle.greysmall15,
              ),
            ),
            SizedBox(height: 20),
            // Date Picker Field
            Obx(() {
              dateSelect.text = controller.selectedDate.value;
              return CustomTextFormField(
                hintText: "  MM/DD/YYYY",
                SufixIcon: Icons.calendar_today,
                readOnly: true,
                onTap: () {
                  controller.pickDateOfBirth(context);
                },
                controller: dateSelect,
              );
            }),
            SizedBox(height: 15),
            // Time Slot Section
            Obx(() {
              if (controller.selectedDate.value.isNotEmpty) {
                return Container(width: w/1.1,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Fatima's Available timings on ${controller.selectedDate.value}:",
                        style: AppTextstyle.blacksmall,
                      ),
                      SizedBox(height: 10),
                      _buildTimeSlots(controller,h),
                    ],
                  ),
                );
              }
              return SizedBox.shrink();
            }),
            SizedBox(height: 30),
            // Time Zone and Invitee Fields
            _buildDropdownField('Select your time zone', Icons.language),
            SizedBox(height: 15),
            _buildInviteeField(),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCancelButton(),
                _buildRequestCallButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Time Slots
  Widget _buildTimeSlots(RequestUserCallController controller,h) {
    return Column(
      children: [
        _buildTimeSlotChip('10:00 AM - 11:00 AM EST', false, controller,h),
        _buildTimeSlotChip('01:00 PM - 03:00 PM EST', false, controller,h),

      ],
    );
  }

  // Time Slot Chip
  Widget _buildTimeSlotChip(String timeSlot, bool isSelected, RequestUserCallController controller,h) {
    return Obx(() {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5), // Adjust padding as needed
        child: Container(
          // width: w,
          height: h/25,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: kbuttionColour)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(timeSlot, style: AppTextstyle.blacksmall),


            ],
          ),

        )
      );
    });
  }

  // Dropdown Field for Time zone
  Widget _buildDropdownField(String hint, IconData icon) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: hint,
        labelStyle: TextStyle(color: Colors.orange),
        prefixIcon: Icon(icon, color: Colors.orange),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.orange),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.orange),
        ),
      ),
      items: ['Option 1', 'Option 2'].map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: (newValue) {
        controller.selectedTimeZone.value = newValue!;
      },
    );
  }

  // Invitee Field
  Widget _buildInviteeField() {
    return TextField(
      decoration: InputDecoration(
        labelText: "Invitees",
        labelStyle: TextStyle(color: Colors.orange),
        prefixIcon: Icon(Icons.person, color: Colors.orange),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.orange),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.orange),
        ),
      ),
    );
  }

  // Cancel Button
  Widget _buildCancelButton() {
    return OutlinedButton(
      onPressed: () {
        // Handle cancel action
      },
      child: Text('Cancel', style: TextStyle(color: Colors.purple.shade800)),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Colors.purple.shade800),
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      ),
    );
  }

  // Request Call Button
  Widget _buildRequestCallButton() {
    return ElevatedButton(
      onPressed: () {
        // Handle request call action
        if (controller.selectedTimeSlot.value.isNotEmpty) {
          print('Requesting a call for ${controller.selectedTimeSlot.value}');
        } else {
          print('No time slot selected');
        }
      },
      child: Text('Request a Call'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.purple.shade800,
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      ),
    );
  }
}
