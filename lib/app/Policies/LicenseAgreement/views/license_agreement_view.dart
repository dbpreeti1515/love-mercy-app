import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../utils/AppColour.dart';
import '../../../utils/AppWidgets.dart';
import '../controllers/license_agreement_controller.dart';

class LicenseAgreementView extends GetView<LicenseAgreementController> {
   LicenseAgreementView({super.key});
  @override
  LicenseAgreementController controller = Get.put(LicenseAgreementController());
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'License Agreement',
        backgroundColor: kPrimaryColor,
        iconColor: kwhiteColor,
        onBackPressed: () {
          Navigator.of(context).pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  // Example license agreement text
                  'This is a sample License Agreement. Please read carefully the terms and conditions of this license before proceeding. By clicking "I Agree" or by using this application, you are agreeing to be bound by the terms of this agreement.',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                // Checkbox(
                //   value: controller.isAgreed.value,
                //   onChanged: (value) {
                //     controller.toggleAgreement();
                //   },
                //   activeColor: Colors.purple,
                // ),

              ],
            ),
            SizedBox(height: 20),


        ]),

    ));
  }
}
