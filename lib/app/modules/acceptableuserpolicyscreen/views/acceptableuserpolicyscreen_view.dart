import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import '../controllers/acceptableuserpolicyscreen_controller.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

class AcceptableuserpolicyscreenView extends GetView<AcceptableuserpolicyscreenController> {
   AcceptableuserpolicyscreenView({super.key});
   AcceptableuserpolicyscreenController controller = Get.put(AcceptableuserpolicyscreenController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Acceptable Use Policy',
        backgroundColor: kPrimaryColor,
        iconColor:
        Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  // Example acceptable use policy text
                  'Acceptable Use Policy\n\n'
                      'Please read this Acceptable Use Policy carefully before using our services. By accessing or using our services, you agree to comply with and be bound by the following terms and conditions:\n\n'
                      '1. You agree not to use our services for any illegal or unauthorized purposes.\n'
                      '2. You agree not to use our services to distribute malicious software or engage in any form of cyber-attack.\n'
                      '3. You agree not to attempt to gain unauthorized access to our systems or to other users\' accounts.\n'
                      '4. You agree not to use our services to infringe on the intellectual property rights of others.\n'
                      '5. You agree to comply with all applicable laws, regulations, and rules when using our services.\n\n'
                      'Violation of this Acceptable Use Policy may result in the suspension or termination of your access to our services. We reserve the right to modify this policy at any time. Your continued use of our services after any modifications indicates your acceptance of the new terms.',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            SizedBox(height: 20),
            Obx(() => Row(
              children: [
                Checkbox(
                  value: controller.isAgreed.value,
                  onChanged: (value) {
                    controller.toggleAgreement();
                  },
                  activeColor: kPrimaryColor,
                ),
                Expanded(
                  child: Text(
                    'I have read and agree to the Acceptable Use Policy',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            )),
            SizedBox(height: 20),
            Obx(() => ElevatedButton(
              onPressed: controller.isAgreed.value
                  ? () {
                // Action to perform if the user agrees
                print('Proceeding after agreeing to the Acceptable Use Policy');
                // Navigate to the next screen or perform an action
              }
                  : null, // Button is disabled until the checkbox is checked
              child: Text('Proceed',style: AppTextstyle.whitemid,),
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                disabledBackgroundColor: kPrimaryColor, // Disabled button color
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
