import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/userSignupScreen/views/user_signup_screen_view.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import '../controllers/return_policy_controller.dart';

class ReturnPolicyView extends GetView<ReturnPolicyController> {
  const ReturnPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the ReturnPolicyController if not done elsewhere
    Get.put(ReturnPolicyController());

    return Scaffold(
      appBar:CustomAppBar(
        title: 'Return Policy',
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
                  // Example return policy text
                  'Return Policy\n\n'
                      'We appreciate your purchase and hope you are satisfied with your items. If for any reason you are not completely satisfied with your purchase, you may return it to us for a full refund or an exchange. '
                      'Please read our detailed return policy below:\n\n'
                      '1. All returns must be postmarked within 30 days of the purchase date.\n'
                      '2. All returned items must be in new and unused condition, with all original tags and labels attached.\n'
                      '3. A refund will be issued to the original method of payment once we have received and inspected the returned item.\n\n'
                      'For more information on our return policy, feel free to contact our support team.',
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
                    'I have read and agree to the Return Policy',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            )),
            SizedBox(height: 20),
            Obx(() => ElevatedButton(
              onPressed: controller.isAgreed.value
                  ? () {
                Get.to(() => UserSignupScreenView());
                print('Proceeding after agreeing to the return policy');
                // Navigate to the next screen or perform an action
              }
                  : null, // Button is disabled until the checkbox is checked
              child: Text('Proceed',style: AppTextstyle.whitemid,),
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                disabledBackgroundColor: Colors.grey, // Disabled button color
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
