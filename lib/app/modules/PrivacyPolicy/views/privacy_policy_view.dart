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
    Get.put(PrivacyPolicyController());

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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Privacy Policy',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'This privacy notice for In Love & Mercy ("we," "us," or "our") describes how and why we might collect, store, use, and/or share ("process") your information when you use our services ("Services").',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              '2. HOW DO WE PROCESS YOUR INFORMATION?',
              style: AppTextstyle.primarysmall16.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'In Short: We process your information to provide, improve, and administer our Services, communicate with you, for security and fraud prevention, and to comply with law. We may also process your information for other purposes with your consent.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 8.0),
            Text(
              'We process your personal information for a variety of reasons, depending on how you interact with our Services, including:',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 8.0),
            Text(
              '• To facilitate account creation and authentication and manage user accounts.\n'
                  '• To deliver and facilitate delivery of services to the user.\n'
                  '• To respond to user inquiries/offer support.\n'
                  '• To fulfill and manage your orders, payments, and returns.\n'
                  '• To enable user-to-user communications.\n'
                  '• To request feedback and contact you about your use of Services.\n'
                  '• To send you marketing and promotional communications.\n'
                  '• To deliver targeted advertising tailored to your interests.\n'
                  '• To protect our Services through fraud monitoring and prevention.\n'
                  '• To determine the effectiveness of marketing campaigns.\n'
                  '• To save or protect an individual’s vital interest.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              '3. WHAT LEGAL BASES DO WE RELY ON TO PROCESS YOUR INFORMATION?',
              style: AppTextstyle.primarysmall16.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'In Short: We only process your personal information when we believe it is necessary and we have a valid legal reason to do so under applicable law.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 8.0),
            Text(
              'If you are located in the EU or UK, this section applies to you.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 8.0),
            Text(
              '• Consent: Processing your information with your permission.\n'
                  '• Performance of a Contract: Fulfilling contractual obligations.\n'
                  '• Legitimate Interests: Achieving business goals that don’t override your rights.\n'
                  '• Legal Obligations: Complying with legal requirements.\n'
                  '• Vital Interests: Protecting safety and preventing harm.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              '4. WHEN AND WITH WHOM DO WE SHARE YOUR PERSONAL INFORMATION?',
              style: AppTextstyle.primarysmall16.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'We may share your personal information in the following situations:\n'
                  '• Business Transfers: During business mergers or acquisitions.\n'
                  '• Google Maps API: For location services.\n'
                  '• Affiliates: With our parent company or subsidiaries.\n'
                  '• Business Partners: To provide certain products or services.\n'
                  '• Public Content: When you share publicly in the Services.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              '5. WHAT IS OUR STANCE ON THIRD-PARTY WEBSITES?',
              style: AppTextstyle.primarysmall16.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'We are not responsible for the safety of any information shared with third parties linked through our Services.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              '6. DO WE USE COOKIES AND OTHER TRACKING TECHNOLOGIES?',
              style: AppTextstyle.primarysmall16.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'We may use cookies and tracking technologies to collect and store information. See our Cookie Notice for details.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              '7. HOW LONG DO WE KEEP YOUR INFORMATION?',
              style: AppTextstyle.primarysmall16.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'We keep your information as long as necessary to fulfill the purposes outlined in this notice unless otherwise required by law.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              '8. HOW DO WE KEEP YOUR INFORMATION SAFE?',
              style: AppTextstyle.primarysmall16.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'We implement security measures to protect your information. However, no method is 100% secure, and we cannot guarantee complete security.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              '9. DO WE COLLECT INFORMATION FROM MINORS?',
              style: AppTextstyle.primarysmall16.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'We do not knowingly collect data from or market to children under 18. If we learn of such data collection, we will delete it promptly.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              '10. WHAT ARE YOUR PRIVACY RIGHTS?',
              style: AppTextstyle.primarysmall16.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'In some regions, such as the EEA, UK, Switzerland, and Canada, you have rights to access, modify, or delete your data. You may also withdraw consent or opt out of marketing communications.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              '11. CONTROLS FOR DO-NOT-TRACK FEATURES',
              style: AppTextstyle.primarysmall16.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'We do not currently respond to Do-Not-Track browser signals due to the lack of an established standard.',
              style: AppTextstyle.blacksmall12,
            ),

            // Section 12: U.S. Residents Privacy Rights
            Text(
              '12. DO UNITED STATES RESIDENTS HAVE SPECIFIC PRIVACY RIGHTS?',
              style: AppTextstyle.primarysmall16.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            Text(
              'In Short: If you are a resident of California, Colorado, Connecticut, Utah, or Virginia, you are granted specific rights regarding access to your personal information.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 8.0),
            Text(
              'What categories of personal information do we collect?',
              style: AppTextstyle.blacksmall12.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            Text(
              'We have collected the following categories of personal information in the past twelve (12) months:',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 8.0),
            Text(
              '''
Category A: Identifiers - YES
Category C: Protected classification characteristics under state or federal law - YES
Category L: Sensitive personal information - YES

Category B, D, E, F, G, H, I, J, K - NO
''',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 8.0),
            Text(
              'We use and retain the collected personal information as needed to provide the Services. Sensitive personal information may also be used for specific purposes. You have the right to limit its use or disclosure.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              'CCPA Privacy Notice',
              style: AppTextstyle.primarysmall16.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            Text(
              'California residents have specific rights under the CCPA, such as the right to request deletion, to know how their information is used, and to opt-out of selling their data. To exercise these rights, please email us at inloveandmercy@gmail.com.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),

            // Additional Regional Sections
            Text(
              '13. DO OTHER REGIONS HAVE SPECIFIC PRIVACY RIGHTS?',
              style: AppTextstyle.primarysmall16.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            Text(
              'Residents of regions like Australia, New Zealand, and South Africa may have additional rights. Please contact local regulatory bodies or email us at inloveandmercy@gmail.com for assistance.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),

            // Updates Section
            Text(
              '14. DO WE MAKE UPDATES TO THIS NOTICE?',
              style: AppTextstyle.primarysmall16.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            Text(
              'In Short: Yes, we will update this notice as necessary to stay compliant with relevant laws. Updates will be indicated by the "Revised" date at the top of the notice.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),

            // Contact Information
            Text(
              '15. HOW CAN YOU CONTACT US ABOUT THIS NOTICE?',
              style: AppTextstyle.primarysmall16.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            Text(
              'If you have questions or comments about this notice, you may email us at inloveandmercy@gmail.com or contact us by post at:\n\n'
                  'In Love & Mercy\n12175 Emma Lane\nParma Heights, OH 44130\nUnited States',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),

            // Data Review Section
            Text(
              '16. HOW CAN YOU REVIEW, UPDATE, OR DELETE THE DATA WE COLLECT FROM YOU?',
              style: AppTextstyle.primarysmall16.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            Text(
              'Based on applicable laws, you have the right to request access to, update, or delete the data we collect from you. Please email inloveandmercy@gmail.com or submit a data subject access request.',
              style: AppTextstyle.blacksmall12,
            ),
          ],
        ),
      ),
    );
  }
}
