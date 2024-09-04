import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import '../controllers/consent_cookie_banner_screen_controller.dart';
import 'package:inloveandmercy/app/utils/appColour.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

class ConsentCookieBannerScreenView extends GetView<ConsentCookieBannerScreenController> {
   ConsentCookieBannerScreenView({super.key});
ConsentCookieBannerScreenController controller = Get.put(ConsentCookieBannerScreenController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Cookie Consent',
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
                  // Example cookie consent message
                  'Cookie Consent\n\n'
                      'We use cookies to enhance your browsing experience, serve personalized content, and analyze our traffic. By clicking "Accept", you consent to our use of cookies. You can manage your preferences by clicking "Manage Preferences" or learn more about our use of cookies by visiting our privacy policy page.\n\n'
                      'Cookies are small text files that can be used by websites to make a user\'s experience more efficient. We use cookies to personalize content and ads, provide social media features, and analyze our traffic. We also share information about your use of our site with our social media, advertising, and analytics partners.\n\n'
                      'You have the right to decide whether to accept or reject cookies. If you choose to set your web browser to refuse cookies, you may still use our website, but your access to some functionality and areas of our website may be restricted.',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            SizedBox(height: 20),
            Obx(() => Row(
              children: [
                Checkbox(
                  value: controller.isConsentGiven.value,
                  onChanged: (value) {
                    controller.toggleConsent();
                  },
                  activeColor: kPrimaryColor,
                ),
                Expanded(
                  child: Text(
                    'I consent to the use of cookies for a better experience.',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            )),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: controller.isConsentGiven.value
                      ? () {
                    // Action to perform when cookies are accepted
                    print('Cookies accepted.');
                    // Navigate to the next screen or save consent status
                  }
                      : null, // Button is disabled until consent is given
                  child: Text('Accept',style: AppTextstyle.whitemid,),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    disabledBackgroundColor: Colors.grey, // Disabled button color
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Action to perform when cookies are declined
                    print('Cookies declined.');
                    // Navigate to the settings or perform an action for declining consent
                  },
                  child: Text('Decline',style: AppTextstyle.whitemid,),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
