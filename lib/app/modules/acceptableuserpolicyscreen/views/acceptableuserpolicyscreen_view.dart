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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '''
ACCEPTABLE USE POLICY

Last updated March 06, 2024

This Acceptable Use Policy ("Policy") is part of our Terms and Conditions ("Legal Terms") and should therefore be read alongside our main Legal Terms: https://app.termly.io/document/terms-of-service/4615d609-8065-41c2-99fc-b63b1aee55da. If you do not agree with these Legal Terms, please refrain from using our Services. Your continued use of our Services implies acceptance of these Legal Terms.

Please carefully review this Policy which applies to any and all:

(a) uses of our Services (as defined in "Legal Terms")  
(b) forms, materials, consent tools, comments, post, and all other content available on the Services ("Content") and  
(c) material which you contribute to the Services including any upload, post, review, disclosure, ratings, comments, chat etc. in any forum, chatrooms, reviews, and to any interactive services associated with it ("Contribution").

WHO WE ARE

We are In Love & Mercy ("Company," "we," "us," or "our") a company registered in Ohio, United States at __________, __________, OH 44130. We operate the website https://inloveandmercy.com (the "Site"), the mobile application In Love & Mercy (the "App"), as well as any other related products and services that refer or link to this Policy (collectively, the "Services").
                  ''',
                style: TextStyle(fontSize: 16),
              ),
              Text(
                '''

USE OF THE SERVICES

When you use the Services you warrant that you will comply with this Policy and with all applicable laws.

You also acknowledge that you may not:
1. Systematically retrieve data or other content from the Services to create or compile, directly or indirectly, a collection, compilation, database, or directory without written permission from us.
2. Make any unauthorized use of the Services, including collecting usernames and/or email addresses of users by electronic or other means for the purpose of sending unsolicited email, or creating user accounts by automated means or under false pretenses.
3. Circumvent, disable, or otherwise interfere with security-related features of the Services, including features that prevent or restrict the use or copying of any Content or enforce limitations on the use of the Services and/or the Content contained therein.
4. Engage in unauthorized framing of or linking to the Services.
5. Trick, defraud, or mislead us and other users, especially in any attempt to learn sensitive account information such as user passwords.
6. Make improper use of our Services, including our support services or submit false reports of abuse or misconduct.
7. Engage in any automated use of the Services, such as using scripts to send comments or messages, or using any data mining, robots, or similar data gathering and extraction tools.
8. Interfere with, disrupt, or create an undue burden on the Services or the networks or the Services connected.
9. Attempt to impersonate another user or person or use the username of another user.
10. Use any information obtained from the Services in order to harass, abuse, or harm another person.
11. Use the Services as part of any effort to compete with us or otherwise use the Services and/or the Content for any revenue-generating endeavor or commercial enterprise.
12. Decipher, decompile, disassemble, or reverse engineer any of the software comprising or in any way making up a part of the Services, except as expressly permitted by applicable law.
13. Attempt to bypass any measures of the Services designed to prevent or restrict access to the Services, or any portion of the Services.
14. Harass, annoy, intimidate, or threaten any of our employees or agents engaged in providing any portion of the Services to you.
15. Delete the copyright or other proprietary rights notice from any Content.
16. Copy or adapt the Services’ software, including but not limited to Flash, PHP, HTML, JavaScript, or other code.
17. Upload or transmit (or attempt to upload or to transmit) viruses, Trojan horses, or other material that interferes with any party’s uninterrupted use and enjoyment of the Services.
18. Engage in gathering personal information such as email addresses, telephone numbers, addresses, financial information, or any other kind of information of our members.
19. Post in your profile or communicate through any conversations any form of harassment, racism, bigotry, violence, or invasion of privacy.
20. Provide false information in your profile. The information that you include about yourself in your profile will be accurate and truthful.

Violation of these terms may result in suspension or termination of access to our services. Legal actions may also be taken if deemed necessary.
                  ''',
                style: TextStyle(fontSize: 16),
              ),
              Text(
                '''
COMMUNITY/FORUM GUIDELINES

You have registered as a member of In Love & Mercy solely for the purpose of finding a Muslim spouse OR you are a parent/ wali who has registered on behalf of their child WITH THEIR PERMISSION. 

You may not assign or otherwise transfer your account to any other person or entity. You commit to keeping all information provided to you by other members of In Love & Mercy private and confidential and you will obtain the permission of the member who provided it to you prior to sharing it with a third party.

You will not:
1. Request money, or any other form of financial assistance, from any member that you meet on In Love & Mercy services. Any attempt to do so may result in your details being shared with legal teams, lawyers, the Police, or other authorities for investigation.
2. Send money or financial assets to members you meet on the platform. Any attempt to do so may result in legal action.
3. Participate in funds transfer or asset transfer arrangements organized by other members.
4. Load or distribute any viruses or harmful software.
5. Post or communicate vulgar material, pictures, video calls, or Un-Islamic content. Users engaging in such activities will be banned with no refund.
6. Promote harmful, criminal thoughts or actions, or harassment in any form, including racism, bigotry, violence, or privacy invasion.
7. Send unsolicited mass mailings, spam, or chain letters, or use the platform for promoting business or products.
8. Gather personal information such as email addresses, telephone numbers, or financial details from other members.

Your profile must:
- Contain accurate and truthful information about yourself. Any false representation will result in consequences, including potential legal action.
- Include authentic, truthful, and recent photographs. You must have explicit consent to upload images featuring others.

Please note:
1. Admins monitor conversations for member safety. Conversations may be reviewed without exception.
2. Contact details may only be shared after compatibility is established. Premature sharing may result in account suspension.
3. Once conversations move off-platform, In Love & Mercy holds no liability for disputes or issues. It is your responsibility to conduct due diligence when considering a prospective spouse.

Violation of these guidelines may result in account suspension, ban, or legal action.
                  ''',
                style: TextStyle(fontSize: 16),
              ),
              Text(
                '''
CONTRIBUTIONS

In this Policy, the term "Contributions" means:
- Any data, information, software, text, code, music, scripts, sound, graphics, photos, videos, tags, messages, interactive features, or other materials that you post, share, upload, submit, or otherwise provide in any manner on or through to the Services; or
- Any other content, materials, or data you provide to In Love & Mercy or use with the Services.

Some areas of the Services may allow users to upload, transmit, or post Contributions. We may but are under no obligation to review or moderate the Contributions made on the Services, and we expressly exclude our liability for any loss or damage resulting from any of our users' breach of this Policy. Please report any Contribution that you believe breaches this Policy; however, we will determine, in our sole discretion, whether a Contribution is indeed in breach of this Policy.

You warrant that:
1. You are the creator and owner of or have the necessary licenses, rights, consents, releases, and permissions to use and to authorize us, the Services, and other users of the Services to use your Contributions in any manner contemplated by the Services and this Policy.
2. All your Contributions comply with applicable laws and are original and true (if they represent your opinion or facts).
3. The creation, distribution, transmission, public display, or performance, and the accessing, downloading, or copying of your Contributions do not and will not infringe the proprietary rights, including but not limited to the copyright, patent, trademark, trade secret, or moral rights of any third party.
4. You have the verifiable consent, release, and/or permission of each identifiable individual person in your Contributions to use their name or likeness in any manner contemplated by the Services and this Policy.

You also agree that you will not post, transmit, or upload any Contribution that:
- Is in breach of applicable laws, regulations, or legal obligations.
- Is defamatory, obscene, offensive, hateful, or threatening.
- Is false, misleading, or inaccurate.
- Promotes violence, terrorism, or physical harm against others.
- Violates child protection laws or contains child sexual abuse material.
- Contains unauthorized advertising, spam, pyramid schemes, or solicitation.
- Infringes intellectual property rights or the privacy of others.
- Misrepresents your identity or who the Contribution is from.

Violation of these terms may result in suspension, ban, or legal action, including removal of the Contribution.
                  ''',
                style: TextStyle(fontSize: 16),
              ),
              Text(
                '''
CONSEQUENCES OF BREACHING THIS POLICY

The consequences for violating our Policy will vary depending on the severity of the breach and the user's history on the Services. For example:

- We may, in some cases, give you a warning and/or remove the infringing Contribution.
- If your breach is serious or if you continue to breach our Legal Terms and this Policy, we have the right to suspend or terminate your access to and use of our Services and, if applicable, disable your account.
- We may notify law enforcement or issue legal proceedings against you when we believe that there is a genuine risk to an individual or a threat to public safety.

We exclude our liability for all actions we may take in response to any of your breaches of this Policy.

COMPLAINTS AND REMOVAL OF LEGITIMATE CONTENT

If you consider that some Content or Contribution has been mistakenly removed or blocked from the Services, please contact us using the details provided at the bottom of this document. We will promptly review our decision to remove such Content or Contribution. The Content or Contribution may remain unavailable while we conduct the review process.

Please note:
- Once you take your conversations OFF In Love & Mercy and its mobile application, In Love & Mercy is not implicated in any disputes or issues between you and other members.
- It is your responsibility to conduct due diligence and make appropriate checks and investigations when searching for a spouse offline.
- Profiles are manually approved within 24-48 hours. Any profiles deemed suspicious or fraudulent will be rejected immediately, resulting in a permanent ban with NO refund.
- Spamming the contact email or sending inappropriate messages to anyone, including the admin, can result in a permanent ban.
- Abuse directed at staff will NOT be tolerated in any way, shape, or form and will result in a permanent ban without refund.

DISCLAIMER

In Love & Mercy is under no obligation to monitor users’ activities, and we disclaim any responsibility for any user’s misuse of the Services. In Love & Mercy has no responsibility for any user or other Content or Contribution created, maintained, stored, transmitted, or accessible on or through the Services, and is not obligated to monitor or exercise any editorial control over such material.

If In Love & Mercy becomes aware that any such Content or Contribution violates this Policy, we may:
1. Remove such Content or Contribution.
2. Block your account.
3. Report the breach to the police or appropriate regulatory authority.

Unless otherwise stated in this Policy, In Love & Mercy disclaims any obligation to any person who has not entered into an agreement with In Love & Mercy for the use of the Services.
                  ''',
                style: TextStyle(fontSize: 16),
              ),
              Text(
                '''
REPORTING A BREACH OF THIS POLICY

We may but are under no obligation to review or moderate the Contributions made on the Services, and we expressly exclude our liability for any loss or damage resulting from any of our users' breach of this Policy.

If you consider that any Content or Contribution:
We will reasonably determine whether a Content or Contribution breaches this Policy.

HOW CAN YOU CONTACT US ABOUT THIS POLICY?

If you have any further questions or comments or wish to report any problematic Content or Contribution, you may contact us by:

Email: inloveandmercy@gmail.com
                  ''',
                style: TextStyle(fontSize: 16),
              ),

              SizedBox(height: 20),
          
              SizedBox(height: 20),
          
            ],
          ),
        ),
      ),
    );
  }
}
