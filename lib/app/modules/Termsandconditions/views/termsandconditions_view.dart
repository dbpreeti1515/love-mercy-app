import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppColour.dart';

import '../../../utils/AppWidgets.dart';
import '../../../utils/appStyle.dart';
import '../controllers/termsandconditions_controller.dart';

class TermsandconditionsView extends GetView<TermsandconditionsController> {
  const TermsandconditionsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar:CustomAppBar(
        title: 'Terms and Conditions',
        backgroundColor: kPrimaryColor,
        iconColor: kwhiteColor,
        onBackPressed: () {
          Navigator.of(context).pop();
        },
      ),
      body:  SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Terms and Conditions',
                style: AppTextstyle.primarysmall,
              ),
              SizedBox(height: 16.0),
              Text(
                'Last updated: [Date]',
                style: AppTextstyle.blacksmall,
              ),
              SizedBox(height: 24.0),
              Text(
                'Welcome to our app. These Terms and Conditions outline the rules and regulations for the use of our application. By accessing this application, we assume you accept these terms and conditions in full. Do not continue to use the app if you do not accept all of the terms and conditions stated on this page.',
                style: AppTextstyle.blackmid,
              ),
              SizedBox(height: 16.0),
              Text(
                '1. Intellectual Property Rights',
                style: AppTextstyle.primaryMid.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                'Other than the content you own, under these Terms, we own all the intellectual property rights and materials contained in this application.',
                style: AppTextstyle.blackmid,
              ),
              SizedBox(height: 16.0),
              Text(
                '2. Restrictions',
                style: AppTextstyle.primaryMid.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                'You are specifically restricted from all of the following:',
                style: AppTextstyle.blackmid,
              ),
              SizedBox(height: 8.0),
              Text(
                '• Publishing any application material in any media\n• Selling, sublicensing, and/or otherwise commercializing any application material\n• Using this application in any way that is or may be damaging to this application\n• Using this application contrary to applicable laws and regulations\n• Engaging in any data mining, data harvesting, data extracting, or any other similar activity in relation to this application',
                style: AppTextstyle.blackmid,
              ),
              SizedBox(height: 16.0),
              Text(
                '3. Your Content',
                style: AppTextstyle.primaryMid.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                'In these terms and conditions, "Your Content" shall mean any audio, video, text, images, or other material you choose to display on this application. By displaying Your Content, you grant us a non-exclusive, worldwide irrevocable, sub-licensable license to use, reproduce, adapt, publish, translate, and distribute it in any and all media.',
                style: AppTextstyle.blackmid,
              ),
              SizedBox(height: 16.0),
              Text(
                '4. No warranties',
                style: AppTextstyle.primaryMid.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                'This application is provided "as is," with all faults, and we express no representations or warranties of any kind related to this application or the materials contained on this application.',
                style: AppTextstyle.blackmid,
              ),
              SizedBox(height: 16.0),
              Text(
                '5. Limitation of liability',
                style: AppTextstyle.primaryMid.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                'In no event shall we, nor any of our officers, directors, and employees, be held liable for anything arising out of or in any way connected with your use of this application whether such liability is under contract. We shall not be held liable for any indirect, consequential, or special liability arising out of or in any way related to your use of this application.',
                style: AppTextstyle.blackmid,
              ),
              SizedBox(height: 16.0),
              Text(
                '6. Indemnification',
                style: AppTextstyle.primaryMid.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                'You hereby indemnify to the fullest extent us from and against any and all liabilities, costs, demands, causes of action, damages, and expenses arising in any way related to your breach of any of the provisions of these Terms.',
                style: AppTextstyle.blackmid,
              ),
              SizedBox(height: 16.0),
              Text(
                '7. Variation of Terms',
                style: AppTextstyle.primaryMid.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                'We are permitted to revise these Terms at any time as we see fit, and by using this application you are expected to review these Terms on a regular basis.',
                style: AppTextstyle.blackmid,
              ),
              SizedBox(height: 16.0),
              Text(
                '8. Governing Law & Jurisdiction',
                style: AppTextstyle.primaryMid.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                'These Terms will be governed by and interpreted in accordance with the laws of the State, and you submit to the non-exclusive jurisdiction of the state and federal courts located in the State for the resolution of any disputes.',
                style: AppTextstyle.blackmid,
              ),
            ],
          ),
        ),
      )
    );
  }
}
