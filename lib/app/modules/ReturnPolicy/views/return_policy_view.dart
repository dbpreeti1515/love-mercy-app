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
      appBar: CustomAppBar(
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
                  '''
Return Policy

Last updated March 06, 2024

REFUNDS

All sales are final and no refund will be issued.

QUESTIONS

If you have any questions concerning our return policy, please contact us at:

inloveandmercy@gmail.com
                  ''',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}
