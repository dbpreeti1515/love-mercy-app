import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/app/utils/applanguage.dart';

import '../../../utils/AppColour.dart';
import '../../../utils/AppWidgets.dart';
import '../controllers/verify_youridentity_screen_controller.dart';

class VerifyYouridentityScreenView
    extends GetView<VerifyYouridentityScreenController> {
   VerifyYouridentityScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width  ;

    return Scaffold(
      appBar:  CustomAppBar(
        title: '',
        backgroundColor: Colors.transparent,
        iconColor:
        Colors.black,

      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: h / 20),
            AppTextNunito(
              text: "Let's Verify Your Identity",
              style: AppTextstyle.primaryMid,
            ),
            SizedBox(height: h / 50),
            AppTextRoboto(
              text: AppLanguage.VerifyIdentity[AppLanguage.language],
              textAlign: TextAlign.center,
              style: AppTextstyle.blackmidlight,
              maxLines: 5,
            ),
            SizedBox(height: h/20,),
            Container(
              width: w,
              padding:  EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    spreadRadius: 2,
                    blurRadius: 5,
                  ),
                ],
              ),
              child:Column(
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                   AppTextNunito(text: "Upload Your Government ID: ",style: AppTextstyle.primaryMidsmall,),
                      GestureDetector(
                        onTap: (){
                          Get.toNamed("/scan-govt-id-screen");
                        },
                        child: CircleAvatar(
                          radius: 12,
                          child: Icon(Icons.add,color: kPrimaryColor,size: 20,),
                        ),
                      ),

                      ] ),
                  SizedBox(height: h/50,),
                  Container
                    (padding: EdgeInsets.only(right: h/20),
                      child: AppTextRoboto(text: AppLanguage.driverlicence[AppLanguage.language],style: AppTextstyle.greysmall20,maxLines: 3,))
                ],
              ) ,
            ),
            const SizedBox(height: 20),
            Container(
              width: w,
              padding:  EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    spreadRadius: 2,
                    blurRadius: 5,
                  ),
                ],
              ),
              child:Column(
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppTextNunito(text: "Take a Selfie :",style: AppTextstyle.primaryMidsmall,),
                        GestureDetector(onTap: (){
                          Get.toNamed("/face-capture-screen");
                        },
                          child: CircleAvatar(
                            radius: 12,
                            child: Icon(Icons.add,color: kPrimaryColor,size: 20,),
                          ),
                        ),

                      ] ),
                  SizedBox(height: h/50,),
                  Container
                    (padding: EdgeInsets.only(right: h/20),
                      child: AppTextRoboto(text: AppLanguage.selfiverify[AppLanguage.language],style: AppTextstyle.greysmall20,maxLines: 3,))
                ],
              ) ,
            ),
            // Take a Selfie Card



          ],
        ),
      ),

    );
  }
}
