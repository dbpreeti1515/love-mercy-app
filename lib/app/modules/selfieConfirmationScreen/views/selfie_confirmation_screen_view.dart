import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/utils/AppWidgets.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';

class SelfieConfirmationScreenView extends StatefulWidget {
  final String imagePath;

  const SelfieConfirmationScreenView({Key? key, required this.imagePath}) : super(key: key);

  @override
  _SelfieConfirmationScreenViewState createState() => _SelfieConfirmationScreenViewState();
}

class _SelfieConfirmationScreenViewState extends State<SelfieConfirmationScreenView> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      // appBar: AppBar(
      //   title: const Text(
      //     'Capture Your Photo',
      //     style: TextStyle(color: Colors.white),
      //   ),
      //   backgroundColor: Colors.purple,
      //   centerTitle: true,
      // ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * 0.08, vertical: h * 0.03),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: h/15,),
            AppTextNunito(text: "Capture Your Photo",style: AppTextstyle.primarysmall,),
            // Instructional text
             AppTextNunito(text:
              "Please take a clear selfie to complete your profile",
              textAlign: TextAlign.center,
              style: AppTextstyle.greysmall,
            ),
            SizedBox(height: h * 0.05),

            // Display captured image in an oval shape
            Image.file(
              File(widget.imagePath),
              fit: BoxFit.cover,
              width: w /1,
              height: h /2,
            ),
            SizedBox(height: h * 0.05),

            // Action Buttons: "Take Again" and "Confirm"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                AppButtonlarge(color: Colors.white,width: w/3.5,text: "Take Again",style: AppTextstyle.blacksmall, onPress: (){
                  Get.back();
                }),

                AppButtonlarge(width: w/3.5,text: "Confirm", onPress: (){
                  Get.toNamed("/profile-verify-badge-screen");

                }),
              ],
            ),
            SizedBox(height: h * 0.02),

            // Displaying count for demonstration purposes
            // Text(
            //   'Button pressed: $count times',
            //   style: TextStyle(fontSize: 16, color: Colors.black),
            // ),
          ],
        ),
      ),
    );
  }
}
