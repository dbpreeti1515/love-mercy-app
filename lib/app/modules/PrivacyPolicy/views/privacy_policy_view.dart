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
              'This privacy notice for In Love & Mercy ("we," "us," or "our"), describes how and why we might collect, store, use, and/or share ("process") your information when you use our services ("Services"), such as when you:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Visit our website at https://inloveandmercy.com, or any website of ours that links to this privacy notice',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Download and use our mobile application (In Love & Mercy), or any other application of ours that links to this privacy notice',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Engage with us in other related ways, including any sales, marketing, or events',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              'Questions or concerns? Reading this privacy notice will help you understand your privacy rights and choices. If you do not agree with our policies and practices, please do not use our Services. If you still have any questions or concerns, please contact us at inloveandmercy@gmail.com.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),

            Text(
              'SUMMARY OF KEY POINTS',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'This summary provides key points from our privacy notice, but you can find out more details about any of these topics by clicking the link following each key point or by using our table of contents below to find the section you are looking for.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'What personal information do we process? When you visit, use, or navigate our Services, we may process personal information depending on how you interact with us and the Services, the choices you make, and the products and features you use. Learn more about personal information you disclose to us.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Do we process any sensitive personal information? We may process sensitive personal information when necessary with your consent or as otherwise permitted by applicable law. Learn more about sensitive information we process.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Do we receive any information from third parties? We do not receive any information from third parties.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'How do we process your information? We process your information to provide, improve, and administer our Services, communicate with you, for security and fraud prevention, and to comply with law. We may also process your information for other purposes with your consent. We process your information only when we have a valid legal reason to do so. Learn more about how we process your information.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'In what situations and with which parties do we share personal information? We may share information in specific situations and with specific third parties. Learn more about when and with whom we share your personal information.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'How do we keep your information safe? We have organizational and technical processes and procedures in place to protect your personal information. However, no electronic transmission over the internet or information storage technology can be guaranteed to be 100% secure, so we cannot promise or guarantee that hackers, cybercriminals, or other unauthorized third parties will not be able to defeat our security and improperly collect, access, steal, or modify your information. Learn more about how we keep your information safe.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'What are your rights? Depending on where you are located geographically, the applicable privacy law may mean you have certain rights regarding your personal information. Learn more about your privacy rights.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'How do you exercise your rights? The easiest way to exercise your rights is by submitting a data subject access request, or by contacting us. We will consider and act upon any request in accordance with applicable data protection laws.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Want to learn more about what we do with any information we collect? Review the privacy notice in full.',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),

            Text(
              'TABLE OF CONTENTS',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              '1. WHAT INFORMATION DO WE COLLECT?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '2. HOW DO WE PROCESS YOUR INFORMATION?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '3. WHAT LEGAL BASES DO WE RELY ON TO PROCESS YOUR PERSONAL INFORMATION?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '4. WHEN AND WITH WHOM DO WE SHARE YOUR PERSONAL INFORMATION?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '5. WHAT IS OUR STANCE ON THIRD-PARTY WEBSITES?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '6. DO WE USE COOKIES AND OTHER TRACKING TECHNOLOGIES?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '7. HOW LONG DO WE KEEP YOUR INFORMATION?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '8. HOW DO WE KEEP YOUR INFORMATION SAFE?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '9. DO WE COLLECT INFORMATION FROM MINORS?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '10. WHAT ARE YOUR PRIVACY RIGHTS?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '11. CONTROLS FOR DO-NOT-TRACK FEATURES',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '12. DO UNITED STATES RESIDENTS HAVE SPECIFIC PRIVACY RIGHTS?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '13. DO OTHER REGIONS HAVE SPECIFIC PRIVACY RIGHTS?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '14. DO WE MAKE UPDATES TO THIS NOTICE?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '15. HOW CAN YOU CONTACT US ABOUT THIS NOTICE?',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '16. HOW CAN YOU REVIEW, UPDATE, OR DELETE THE DATA WE COLLECT FROM YOU?',
              style: AppTextstyle.blacksmall12,
            ),
            const SizedBox(height: 16.0),
            Text(
              '1. WHAT INFORMATION DO WE COLLECT?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'Personal information you disclose to us',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'In Short: We collect personal information that you provide to us.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We collect personal information that you voluntarily provide to us when you register on the Services, express an interest in obtaining information about us or our products and Services, when you participate in activities on the Services, or otherwise when you contact us.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Personal Information Provided by You. The personal information that we collect depends on the context of your interactions with us and the Services, the choices you make, and the products and features you use. The personal information we collect may include the following:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Names',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Email addresses',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Job titles',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Usernames',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Passwords',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Contact preferences',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Contact or authentication data',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Billing addresses',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Debit/credit card numbers',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Bio information via bio forms',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Sensitive Information. When necessary, with your consent or as otherwise permitted by applicable law, we process the following categories of sensitive information:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Information revealing race or ethnic origin',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Information revealing religious or philosophical beliefs',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Biometric data',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Personal information including age, location, job title, and personal preferences',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Payment Data. We may collect data necessary to process your payment if you make purchases, such as your payment instrument number, and the security code associated with your payment instrument. All payment data is stored by __________. You may find their privacy notice link(s) here: __________.',
              style: AppTextstyle.blacksmall12,
            ),
            SizedBox(height: 10,),
            Text(
              'Application Data',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'If you use our application(s), we also may collect the following information if you choose to provide us with access or permission:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Geolocation Information. We may request access or permission to track location-based information from your mobile device, either continuously or while you are using our mobile application(s), to provide certain location-based services. If you wish to change our access or permissions, you may do so in your device\'s settings.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Push Notifications. We may request to send you push notifications regarding your account or certain features of the application(s). If you wish to opt out from receiving these types of communications, you may turn them off in your device\'s settings.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'This information is primarily needed to maintain the security and operation of our application(s), for troubleshooting, and for our internal analytics and reporting purposes.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'All personal information that you provide to us must be true, complete, and accurate, and you must notify us of any changes to such personal information.',
              style: AppTextstyle.blacksmall12,
            ),
            SizedBox(height: 10,),




            Text(
              '2. HOW DO WE PROCESS YOUR INFORMATION?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: We process your information to provide, improve, and administer our Services, communicate with you, for security and fraud prevention, and to comply with law. We may also process your information for other purposes with your consent.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We process your personal information for a variety of reasons, depending on how you interact with our Services, including:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• To facilitate account creation and authentication and otherwise manage user accounts. We may process your information so you can create and log in to your account, as well as keep your account in working order.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• To deliver and facilitate delivery of services to the user. We may process your information to provide you with the requested service.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• To respond to user inquiries/offer support to users. We may process your information to respond to your inquiries and solve any potential issues you might have with the requested service.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• To fulfill and manage your orders. We may process your information to fulfill and manage your orders, payments, returns, and exchanges made through the Services.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• To enable user-to-user communications. We may process your information if you choose to use any of our offerings that allow for communication with another user.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• To request feedback. We may process your information when necessary to request feedback and to contact you about your use of our Services.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• To send you marketing and promotional communications. We may process the personal information you send to us for our marketing purposes, if this is in accordance with your marketing preferences. You can opt out of our marketing emails at any time. For more information, see "WHAT ARE YOUR PRIVACY RIGHTS?" below.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• To deliver targeted advertising to you. We may process your information to develop and display personalized content and advertising tailored to your interests, location, and more.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• To protect our Services. We may process your information as part of our efforts to keep our Services safe and secure, including fraud monitoring and prevention.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• To determine the effectiveness of our marketing and promotional campaigns. We may process your information to better understand how to provide marketing and promotional campaigns that are most relevant to you.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• To save or protect an individual\'s vital interest. We may process your information when necessary to save or protect an individual’s vital interest, such as to prevent harm.',
              style: AppTextstyle.blacksmall12,
            ),

            const SizedBox(height: 16.0),
            Text(
              '3. WHAT LEGAL BASES DO WE RELY ON TO PROCESS YOUR INFORMATION?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: We only process your personal information when we believe it is necessary and we have a valid legal reason (i.e., legal basis) to do so under applicable law, like with your consent, to comply with laws, to provide you with services to enter into or fulfill our contractual obligations, to protect your rights, or to fulfill our legitimate business interests.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'If you are located in the EU or UK, this section applies to you.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'The General Data Protection Regulation (GDPR) and UK GDPR require us to explain the valid legal bases we rely on in order to process your personal information. As such, we may rely on the following legal bases to process your personal information:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Consent. We may process your information if you have given us permission (i.e., consent) to use your personal information for a specific purpose. You can withdraw your consent at any time. Learn more about withdrawing your consent.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Performance of a Contract. We may process your personal information when we believe it is necessary to fulfill our contractual obligations to you, including providing our Services or at your request prior to entering into a contract with you.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Legitimate Interests. We may process your information when we believe it is reasonably necessary to achieve our legitimate business interests and those interests do not outweigh your interests and fundamental rights and freedoms. For example, we may process your personal information for some of the purposes described in order to:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '  - Send users information about special offers and discounts on our products and services',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '  - Develop and display personalized and relevant advertising content for our users',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '  - Support our marketing activities',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '  - Diagnose problems and/or prevent fraudulent activities',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '  - Understand how our users use our products and services so we can improve user experience',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Legal Obligations. We may process your information where we believe it is necessary for compliance with our legal obligations, such as to cooperate with a law enforcement body or regulatory agency, exercise or defend our legal rights, or disclose your information as evidence in litigation in which we are involved.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Vital Interests. We may process your information where we believe it is necessary to protect your vital interests or the vital interests of a third party, such as situations involving potential threats to the safety of any person.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'If you are located in Canada, this section applies to you.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We may process your information if you have given us specific permission (i.e., express consent) to use your personal information for a specific purpose, or in situations where your permission can be inferred (i.e., implied consent). You can withdraw your consent at any time.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'In some exceptional cases, we may be legally permitted under applicable law to process your information without your consent, including, for example:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• If collection is clearly in the interests of an individual and consent cannot be obtained in a timely way',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• For investigations and fraud detection and prevention',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• For business transactions provided certain conditions are met',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• If it is contained in a witness statement and the collection is necessary to assess, process, or settle an insurance claim',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• For identifying injured, ill, or deceased persons and communicating with next of kin',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• If we have reasonable grounds to believe an individual has been, is, or may be victim of financial abuse',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• If it is reasonable to expect collection and use with consent would compromise the availability or the accuracy of the information and the collection is reasonable for purposes related to investigating a breach of an agreement or a contravention of the laws of Canada or a province',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• If disclosure is required to comply with a subpoena, warrant, court order, or rules of the court relating to the production of records',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• If it was produced by an individual in the course of their employment, business, or profession and the collection is consistent with the purposes for which the information was produced',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• If the collection is solely for journalistic, artistic, or literary purposes',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• If the information is publicly available and is specified by the regulations',
              style: AppTextstyle.blacksmall12,
            ),

            const SizedBox(height: 16.0),
            Text(
              '4. WHEN AND WITH WHOM DO WE SHARE YOUR PERSONAL INFORMATION?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: We may share information in specific situations described in this section and/or with the following third parties.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We may need to share your personal information in the following situations:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Business Transfers. We may share or transfer your information in connection with, or during negotiations of, any merger, sale of company assets, financing, or acquisition of all or a portion of our business to another company.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• When we use Google Maps Platform APIs. We may share your information with certain Google Maps Platform APIs (e.g., Google Maps API, Places API). We obtain and store on your device ("cache") your location. You may revoke your consent anytime by contacting us at the contact details provided at the end of this document.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Affiliates. We may share your information with our affiliates, in which case we will require those affiliates to honor this privacy notice. Affiliates include our parent company and any subsidiaries, joint venture partners, or other companies that we control or that are under common control with us.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Business Partners. We may share your information with our business partners to offer you certain products, services, or promotions.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Other Users. When you share personal information (for example, by posting comments, contributions, or other content to the Services) or otherwise interact with public areas of the Services, such personal information may be viewed by all users and may be publicly made available outside the Services in perpetuity. Similarly, other users will be able to view descriptions of your activity, communicate with you within our Services, and view your profile.',
              style: AppTextstyle.blacksmall12,
            ),

            const SizedBox(height: 16.0),
            Text(
              '5. WHAT IS OUR STANCE ON THIRD-PARTY WEBSITES?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: We are not responsible for the safety of any information that you share with third parties that we may link to or who advertise on our Services, but are not affiliated with, our Services.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'The Services may link to third-party websites, online services, or mobile applications and/or contain advertisements from third parties that are not affiliated with us and which may link to other websites, services, or applications. Accordingly, we do not make any guarantee regarding any such third parties, and we will not be liable for any loss or damage caused by the use of such third-party websites, services, or applications. The inclusion of a link towards a third-party website, service, or application does not imply an endorsement by us.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We cannot guarantee the safety and privacy of data you provide to any third parties. Any data collected by third parties is not covered by this privacy notice. We are not responsible for the content or privacy and security practices and policies of any third parties, including other websites, services, or applications that may be linked to or from the Services. You should review the policies of such third parties and contact them directly to respond to your questions.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We are using third-party services for payment processing (Stripe) and video call services (ZegoCloud).',
              style: AppTextstyle.blacksmall12,
            ),

            const SizedBox(height: 16.0),
            Text(
              '6. DO WE USE COOKIES AND OTHER TRACKING TECHNOLOGIES?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: We may use cookies and other tracking technologies to collect and store your information.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We may use cookies and similar tracking technologies (like web beacons and pixels) to access or store information. Specific information about how we use such technologies and how you can refuse certain cookies is set out in our Cookie Notice.',
              style: AppTextstyle.blacksmall12,
            ),

            const SizedBox(height: 16.0),
            Text(
              '7. HOW LONG DO WE KEEP YOUR INFORMATION?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: We keep your information for as long as necessary to fulfill the purposes outlined in this privacy notice unless otherwise required by law.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We will only keep your personal information for as long as it is necessary for the purposes set out in this privacy notice, unless a longer retention period is required or permitted by law (such as tax, accounting, or other legal requirements). No purpose in this notice will require us keeping your personal information for longer than the period of time in which users have an account with us.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'When we have no ongoing legitimate business need to process your personal information, we will either delete or anonymize such information, or, if this is not possible (for example, because your personal information has been stored in backup archives), then we will securely store your personal information and isolate it from any further processing until deletion is possible.',
              style: AppTextstyle.blacksmall12,
            ),

            const SizedBox(height: 16.0),
            Text(
              '8. HOW DO WE KEEP YOUR INFORMATION SAFE?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: We aim to protect your personal information through a system of organizational and technical security measures.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We have implemented appropriate and reasonable technical and organizational security measures designed to protect the security of any personal information we process. However, despite our safeguards and efforts to secure your information, no electronic transmission over the Internet or information storage technology can be guaranteed to be 100% secure, so we cannot promise or guarantee that hackers, cybercriminals, or other unauthorized third parties will not be able to defeat our security and improperly collect, access, steal, or modify your information.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Although we will do our best to protect your personal information, transmission of personal information to and from our Services is at your own risk. You should only access the Services within a secure environment.',
              style: AppTextstyle.blacksmall12,
            ),

            const SizedBox(height: 16.0),
            Text(
              '9. DO WE COLLECT INFORMATION FROM MINORS?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: We do not knowingly collect data from or market to children under 18 years of age.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We do not knowingly solicit data from or market to children under 18 years of age. By using the Services, you represent that you are at least 18 or that you are the parent or guardian of such a minor and consent to such minor dependent’s use of the Services. If we learn that personal information from users less than 18 years of age has been collected, we will deactivate the account and take reasonable measures to promptly delete such data from our records.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'If you become aware of any data we may have collected from children under age 18, please contact us at inloveandmercy@gmail.com.',
              style: AppTextstyle.blacksmall12,
            ),

            const SizedBox(height: 16.0),
            Text(
              '10. WHAT ARE YOUR PRIVACY RIGHTS?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: In some regions, such as the European Economic Area (EEA), United Kingdom (UK), Switzerland, and Canada, you have rights that allow you greater access to and control over your personal information. You may review, change, or terminate your account at any time.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'In some regions (like the EEA, UK, Switzerland, and Canada), you have certain rights under applicable data protection laws. These may include the right (i) to request access and obtain a copy of your personal information, (ii) to request rectification or erasure; (iii) to restrict the processing of your personal information; (iv) if applicable, to data portability; and (v) not to be subject to automated decision-making. In certain circumstances, you may also have the right to object to the processing of your personal information. You can make such a request by contacting us by using the contact details provided in the section "HOW CAN YOU CONTACT US ABOUT THIS NOTICE?" below.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We will consider and act upon any request in accordance with applicable data protection laws.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'If you are located in the EEA or UK and you believe we are unlawfully processing your personal information, you also have the right to complain to your Member State data protection authority or UK data protection authority.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'If you are located in Switzerland, you may contact the Federal Data Protection and Information Commissioner.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Withdrawing your consent: If we are relying on your consent to process your personal information, which may be express and/or implied consent depending on the applicable law, you have the right to withdraw your consent at any time. You can withdraw your consent at any time by contacting us by using the contact details provided in the section "HOW CAN YOU CONTACT US ABOUT THIS NOTICE?" below or updating your preferences.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'However, please note that this will not affect the lawfulness of the processing before its withdrawal nor, when applicable law allows, will it affect the processing of your personal information conducted in reliance on lawful processing grounds other than consent.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Opting out of marketing and promotional communications: You can unsubscribe from our marketing and promotional communications at any time by clicking on the unsubscribe link in the emails that we send, replying "STOP" or "UNSUBSCRIBE" to the SMS messages that we send, or by contacting us using the details provided in the section "HOW CAN YOU CONTACT US ABOUT THIS NOTICE?" below. You will then be removed from the marketing lists. However, we may still communicate with you — for example, to send you service-related messages that are necessary for the administration and use of your account, to respond to service requests, or for other non-marketing purposes.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Account Information',
              style: AppTextstyle.primarysmall,
            ),
            Text(
              'If you would at any time like to review or change the information in your account or terminate your account, you can:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Log in to your account settings and update your user account.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Upon your request to terminate your account, we will deactivate or delete your account and information from our active databases. However, we may retain some information in our files to prevent fraud, troubleshoot problems, assist with any investigations, enforce our legal terms and/or comply with applicable legal requirements.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Cookies and similar technologies: Most Web browsers are set to accept cookies by default. If you prefer, you can usually choose to set your browser to remove cookies and to reject cookies. If you choose to remove cookies or reject cookies, this could affect certain features or services of our Services. You may also opt out of interest-based advertising by advertisers on our Services.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'If you have questions or comments about your privacy rights, you may email us at inloveandmercy@gmail.com.',
              style: AppTextstyle.blacksmall12,
            ),

            const SizedBox(height: 16.0),
            Text(
              '11. CONTROLS FOR DO-NOT-TRACK FEATURES',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'Most web browsers and some mobile operating systems and mobile applications include a Do-Not-Track ("DNT") feature or setting you can activate to signal your privacy preference not to have data about your online browsing activities monitored and collected. At this stage no uniform technology standard for recognizing and implementing DNT signals has been finalized.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'As such, we do not currently respond to DNT browser signals or any other mechanism that automatically communicates your choice not to be tracked online. If a standard for online tracking is adopted that we must follow in the future, we will inform you about that practice in a revised version of this privacy notice.',
              style: AppTextstyle.blacksmall12,
            ),


            // Section 12: U.S. Residents Privacy Rights
            Text(
              '12. DO UNITED STATES RESIDENTS HAVE SPECIFIC PRIVACY RIGHTS?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: If you are a resident of California, Colorado, Connecticut, Utah or Virginia, you are granted specific rights regarding access to your personal information.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'What categories of personal information do we collect?',
              style: AppTextstyle.primarysmall,
            ),
            Text(
              'We have collected the following categories of personal information in the past twelve (12) months:',
              style: AppTextstyle.blacksmall12,
            ),
// Data categories
            Text(
              'Category A: Identifiers - Collected',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Category B: Personal information as defined in the California Customer Records statute - Not Collected',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Category C: Protected classification characteristics under state or federal law - Collected',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Category D: Commercial information - Not Collected',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Category E: Biometric information - Not Collected',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Category F: Internet or other similar network activity - Not Collected',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Category G: Geolocation data - Not Collected',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Category H: Audio, electronic, visual, thermal, olfactory, or similar information - Not Collected',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Category I: Professional or employment-related information - Not Collected',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Category J: Education Information - Not Collected',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Category K: Inferences drawn from collected personal information - Not Collected',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Category L: Sensitive Personal Information - Collected',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'We will use and retain the collected personal information as needed to provide the Services.',
              style: AppTextstyle.blacksmall12,
            ),

// Rights information
            Text(
              'Your rights with respect to your personal data:',
              style: AppTextstyle.primarysmall,
            ),
            Text(
              '• Right to request deletion of the data',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Right to be informed - Request to know',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Right to Non-Discrimination for the Exercise of a Consumer’s Privacy Rights',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Right to Limit Use and Disclosure of Sensitive Personal Information',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'To exercise your rights, you can contact us at inloveandmercy101@gmail.com.',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'California Residents:',
              style: AppTextstyle.primarysmall,
            ),
            Text(
              'California Civil Code Section 1798.83, also known as the "Shine The Light" law, permits our users who are California residents to request and obtain from us, once a year and free of charge, information about categories of personal information (if any) we disclosed to third parties for direct marketing purposes.',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'CCPA Privacy Notice:',
              style: AppTextstyle.primarysmall,
            ),
            Text(
              'Under the California Consumer Privacy Act (CCPA), you have the rights listed below.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Right to request deletion, Right to be informed, Right to opt out from future selling or sharing of personal information to third parties.',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'Colorado Residents:',
              style: AppTextstyle.primarysmall,
            ),
            Text(
              'Under the Colorado Privacy Act (CPA), you have the rights to access, delete, or correct inaccuracies in your personal data.',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'Connecticut Residents:',
              style: AppTextstyle.primarysmall,
            ),
            Text(
              'Under the Connecticut Data Privacy Act (CTDPA), you have rights to access, correct, and delete your personal data.',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'Utah Residents:',
              style: AppTextstyle.primarysmall,
            ),
            Text(
              'Under the Utah Consumer Privacy Act (UCPA), you have rights to access and delete your personal data.',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'Virginia Residents:',
              style: AppTextstyle.primarysmall,
            ),
            Text(
              'Under the Virginia Consumer Data Protection Act (VCDPA), you have rights to access, delete, and correct inaccuracies in your personal data.',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'To exercise any of these rights, please contact us at inloveandmercy@gmail.com.',
              style: AppTextstyle.blacksmall12,
            ),

            const SizedBox(height: 16.0),

            // Additional Regional Sections
            Text(
              '13. DO OTHER REGIONS HAVE SPECIFIC PRIVACY RIGHTS?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: You may have additional rights based on the country you reside in.',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'Australia and New Zealand',
              style: AppTextstyle.primarysmall,
            ),
            Text(
              'We collect and process your personal information under the obligations and conditions set by Australia\'s Privacy Act 1988 and New Zealand\'s Privacy Act 2020 (Privacy Act).',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'This privacy notice satisfies the notice requirements defined in both Privacy Acts, in particular: what personal information we collect from you, from which sources, for which purposes, and other recipients of your personal information.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'If you do not wish to provide the personal information necessary to fulfill their applicable purpose, it may affect our ability to provide our services, in particular:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Offer you the products or services that you want',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Respond to or help with your requests',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Manage your account with us',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              '• Confirm your identity and protect your account',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'At any time, you have the right to request access to or correction of your personal information. You can make such a request by contacting us by using the contact details provided in the section "HOW CAN YOU REVIEW, UPDATE, OR DELETE THE DATA WE COLLECT FROM YOU?"',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'If you believe we are unlawfully processing your personal information, you have the right to submit a complaint about a breach of the Australian Privacy Principles to the Office of the Australian Information Commissioner and a breach of New Zealand\'s Privacy Principles to the Office of New Zealand Privacy Commissioner.',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'Republic of South Africa',
              style: AppTextstyle.primarysmall,
            ),
            Text(
              'At any time, you have the right to request access to or correction of your personal information. You can make such a request by contacting us by using the contact details provided in the section "HOW CAN YOU REVIEW, UPDATE, OR DELETE THE DATA WE COLLECT FROM YOU?"',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'If you are unsatisfied with the manner in which we address any complaint with regard to our processing of personal information, you can contact the office of the regulator, the details of which are:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'The Information Regulator (South Africa)',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'General enquiries: enquiries@inforegulator.org.za',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'Complaints (complete POPIA/PAIA form 5): PAIAComplaints@inforegulator.org.za & POPIAComplaints@inforegulator.org.za',
              style: AppTextstyle.blacksmall12,
            ),

            const SizedBox(height: 16.0),

            // Updates Section
            Text(
              '14. DO WE MAKE UPDATES TO THIS NOTICE?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'In Short: Yes, we will update this notice as necessary to stay compliant with relevant laws.',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'We may update this privacy notice from time to time. The updated version will be indicated by an updated "Revised" date and the updated version will be effective as soon as it is accessible. If we make material changes to this privacy notice, we may notify you either by prominently posting a notice of such changes or by directly sending you a notification. We encourage you to review this privacy notice frequently to be informed of how we are protecting your information.',
              style: AppTextstyle.blacksmall12,
            ),SizedBox(height: 10,),

            Text(
              '15. HOW CAN YOU CONTACT US ABOUT THIS NOTICE?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'If you have questions or comments about this notice, you may email us at inloveandmercy101@gmail.com or contact us by post at:',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'In Love & Mercy',
              style: AppTextstyle.blacksmall12,
            ),

            Text(
              'Parma Heights, OH 44130',
              style: AppTextstyle.blacksmall12,
            ),
            Text(
              'United States',
              style: AppTextstyle.blacksmall12,
            ),SizedBox(height: 10,),

            Text(
              '16. HOW CAN YOU REVIEW, UPDATE, OR DELETE THE DATA WE COLLECT FROM YOU?',
              style: AppTextstyle.primarysmall,
            ),
            const SizedBox(height: 16.0),
            Text(
              'Based on the applicable laws of your country, you may have the right to request access to the personal information we collect from you, change that information, or delete it. To request to review, update, or delete your personal information, please fill out and submit a data subject access request.',
              style: AppTextstyle.blacksmall12,
            ),

          ],
        ),
      ),
    );
  }
}
