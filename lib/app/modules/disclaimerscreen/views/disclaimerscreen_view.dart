import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import '../controllers/disclaimerscreen_controller.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

class DisclaimerscreenView extends GetView<DisclaimerscreenController> {
   DisclaimerscreenView({super.key});
  DisclaimerscreenController controller = Get.put(DisclaimerscreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Disclaimer',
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
                  // Example disclaimer text
                  'Disclaimer\n\n'
                      'The information provided by our application is for general informational purposes only. All information on the application is provided in good faith, however we make no representation or warranty of any kind, express or implied, regarding the accuracy, adequacy, validity, reliability, availability, or completeness of any information on the application.\n\n'
                      'Under no circumstance shall we have any liability to you for any loss or damage of any kind incurred as a result of the use of the application or reliance on any information provided on the application. Your use of the application and your reliance on any information on the application is solely at your own risk.\n\n'
                      'We reserve the right to make additions, deletions, or modifications to the contents on the application at any time without prior notice. The application may contain links to external websites that are not provided or maintained by or in any way affiliated with us. Please note that we do not guarantee the accuracy, relevance, timeliness, or completeness of any information on these external websites.',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            SizedBox(height: 20),
            Obx(() => Row(
              children: [
                Checkbox(
                  value: controller.isAcknowledged.value,
                  onChanged: (value) {
                    controller.toggleAcknowledgment();
                  },
                  activeColor: kPrimaryColor,
                ),
                Expanded(
                  child: Text(
                    'I have read and understand the disclaimer.',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            )),
            SizedBox(height: 20),
            Obx(() => ElevatedButton(
              onPressed: controller.isAcknowledged.value
                  ? () {
                // Action to perform when the disclaimer is acknowledged
                print('Acknowledged the disclaimer.');
                // Navigate to the next screen or perform an action
              }
                  : null, // Button is disabled until the disclaimer is acknowledged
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
