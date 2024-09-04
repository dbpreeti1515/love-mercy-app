import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../utils/AppColour.dart';
import '../../../utils/AppWidgets.dart';
import '../../../utils/appStyle.dart';
import '../controllers/privacy_policy_controller.dart';

class PrivacyPolicyView extends GetView<PrivacyPolicyController> {
  const PrivacyPolicyView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Privacy Policy',
        backgroundColor: kPrimaryColor,
        iconColor: kwhiteColor,
        onBackPressed: () {
          Navigator.of(context).pop();
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                'Privacy Policy',
                style: AppTextstyle.primarysmall
            ),

            SizedBox(height: 16.0),
            Text(
                'Last updated: [Date]',
                style: AppTextstyle.blacksmall
            ),
            SizedBox(height: 24.0),
            Text(
              'Welcome to our app. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our application. Please read this privacy policy carefully. If you do not agree with the terms of this privacy policy, please do not access the application.',
              style: AppTextstyle.blackmid,
            ),
            SizedBox(height: 16.0),
            Text(
              '1. Information We Collect',
              style: AppTextstyle.primaryMid.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              'We may collect information about you in a variety of ways. The information we may collect via the application includes:',
              style: AppTextstyle.blackmid,
            ),
            SizedBox(height: 8.0),
            Text(
              '• Personal Data\n• Derivative Data\n• Financial Data\n• Data from Social Networks\n• Mobile Device Data\n• Third-Party Data\n• Data from Contests, Giveaways, and Surveys',
              style: AppTextstyle.blackmid,
            ),
            SizedBox(height: 16.0),
            Text(
              '2. Use of Your Information',
              style: AppTextstyle.primaryMid.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              'Having accurate information about you permits us to provide you with a smooth, efficient, and customized experience. Specifically, we may use information collected about you via the application to:',
              style: AppTextstyle.blackmid,
            ),
            SizedBox(height: 8.0),
            Text(
              '• Assist law enforcement and respond to subpoena.\n• Compile anonymous statistical data and analysis for use internally or with third parties.\n• Create and manage your account.\n• Deliver targeted advertising, coupons, newsletters, and other information regarding promotions and the application to you.\n• Email you regarding your account or order.\n• Enable user-to-user communications.\n• Fulfill and manage purchases, orders, payments, and other transactions related to the application.\n• Monitor and analyze usage and trends to improve your experience with the application.\n• Notify you of updates to the application.\n• Offer new products, services, and/or recommendations to you.\n• Perform other business activities as needed.',
              style: AppTextstyle.blackmid,
            ),
            SizedBox(height: 16.0),
            Text(
              '3. Disclosure of Your Information',
              style: AppTextstyle.primaryMid.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              'We may share information we have collected about you in certain situations. Your information may be disclosed as follows:',
              style: AppTextstyle.blackmid,
            ),
            SizedBox(height: 8.0),
            Text(
              '• By Law or to Protect Rights\n• Business Transfers\n• With Your Consent\n• Affiliates\n• Business Partners\n• Offer Wall\n• Other Third Parties',
              style: AppTextstyle.blackmid,
            ),
            SizedBox(height: 16.0),
            Text(
              '4. Security of Your Information',
              style: AppTextstyle.primaryMid.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              'We use administrative, technical, and physical security measures to help protect your personal information. While we have taken reasonable steps to secure the personal information you provide to us, please be aware that despite our efforts, no security measures are perfect or impenetrable, and no method of data transmission can be guaranteed against any interception or other type of misuse.',
              style: AppTextstyle.blackmid,
            ),
            SizedBox(height: 16.0),
            Text(
              '5. Policy for Children',
              style: AppTextstyle.primaryMid.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              'We do not knowingly solicit information from or market to children under the age of 13. If we learn we have collected personal information from a child under age 13 without verification of parental consent, we will delete that information as quickly as possible.',
              style: AppTextstyle.blackmid,
            ),
            SizedBox(height: 16.0),
            Text(
              '6. Changes to This Privacy Policy',
              style: AppTextstyle.primaryMid.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              'We may update this privacy policy from time to time in order to reflect, for example, changes to our practices or for other operational, legal, or regulatory reasons.',
              style: AppTextstyle.blackmid,
            ),
            SizedBox(height: 16.0),
            Text(
              '7. Contact Us',
              style: AppTextstyle.primaryMid.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              'If you have questions or comments about this privacy policy, please contact us at [contact information].',
              style: AppTextstyle.blackmid,
            ),
          ],
        ),
      )
    );
  }
}
