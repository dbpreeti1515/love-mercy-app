import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/ImmamScreens/navBar/ImmamNavBar/NavBaar.dart';
import 'package:inloveandmercy/app/utils/appImages.dart';
import 'package:inloveandmercy/app/utils/appStyle.dart';
import 'package:inloveandmercy/app/utils/constant.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';
import '../../../../navbar.dart';
import '../../../utils/AppWidgets.dart';
import '../../../zegoService/zegoService.dart';
import '../../appInfo/thanku_screen.dart';
import '../../notificationservice/notificationService.dart';
import '../../session_Management/sessionManagement.dart';
import '../controllers/usersigninscreen_controller.dart';

class UsersigninscreenView extends GetView<UsersigninscreenController> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final SessionManager sessionManager = SessionManager();
  final String userType = Get.arguments?['userType'] ?? 'User';
  final RxBool isLoading = false.obs;

  UsersigninscreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).size.height;
    final double w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              Appimages.background,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: h / 20,
            left: w / 50,
            child: IconButton(
              onPressed: () => Get.back(),
              icon: Icon(Icons.arrow_back_ios, color: Colors.white),
            ),
          ),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: h / 20),
                Image.asset(Appimages.meshgradient, height: h * 0.25),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Text('Sign In', style: AppTextstyle.primaryMid),
                          SizedBox(height: 10),
                          Text('Hello there! Login to continue',
                              style: TextStyle(fontSize: 16, color: Colors.grey),
                              textAlign: TextAlign.center),
                          SizedBox(height: 30),
                          CustomTextField(
                            hintText: 'Email Address',
                            icon: Icons.email,
                            controller: emailController,
                            validator: (value) =>
                            value == null || value.isEmpty ? 'Please enter your email address' : null,
                          ),
                          SizedBox(height: h / 40),
                          CustomTextField(
                            hintText: 'Password',
                            icon: Icons.lock,
                            obscureText: true,
                            controller: passwordController,
                            validator: (value) =>
                            value == null || value.isEmpty ? 'Please enter your password' : null,
                          ),
                          SizedBox(height: h / 90),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () => Get.toNamed('/forgotpassword'),
                                child: Text('Forgot Password?', style: AppTextstyle.blacksmall),
                              ),
                            ],
                          ),
                          SizedBox(height: h / 50),
                          AppButtonlarge(
                            text: 'Sign In',
                            onPress: () async {
                              NotificationService notificationservice = NotificationService();
                              String? deviceToken = await notificationservice.getToken();
                              String? playerToken = await notificationservice.getPlayerId();
                              if (_formKey.currentState!.validate()) {
                                isLoading.value = true;
                                try {
                                  User? user = await controller.signInUser(
                                    emailController.text,
                                    passwordController.text,
                                    userType,deviceToken?? '',playerToken??'',
                                  );

                                  if (user != null) {
                                    await sessionManager.saveUserSession(user.uid, userType);
                                    String collectionName = (userType == 'Imam') ? 'imams' : 'users';

                                    DocumentSnapshot userDoc = await FirebaseFirestore.instance

                                        .collection(collectionName)
                                        .doc(user.uid)
                                        .get();

                                    String userName = userDoc.exists ? userDoc['name'] ?? 'Unknown User' : 'Unknown User';
                                    // ZegoCallService.initZegoCallService(
                                    //   appID: yourAppID, // Your Zego app ID
                                    //   appSign: yourAppSign, // Your App Sign
                                    //   userID: user.uid, // User ID
                                    //   userName: userName??"guest", // User Name
                                    // );
                                    await ZegoUIKitPrebuiltCallInvitationService().init(
                                      appID: yourAppID /*input your AppID*/,
                                      appSign: yourAppSign /*input your AppSign*/,
                                      userID: user.uid,
                                      userName:  userName??'Guest',
                                      plugins: [ZegoUIKitSignalingPlugin()],
                                    );

                                    if (userType == 'Imam') {
                                      Get.off(() => ImmamNavigationBar(), arguments: {
                                        'userId': user.uid,
                                        'userType': userType,
                                      });
                                    } else {
                                      Get.off(() => CustomNavigationBar(), arguments: {
                                        'userId': user.uid,
                                        'userType': userType,
                                      });
                                    }
                                  } else {
                                    print("Sign-in failed: User is null.");
                                  }
                                } catch (error) {
                                  print("Error during sign-in: $error");
                                  Get.snackbar('Sign In Failed', 'Invalid email or password');
                                } finally {
                                  isLoading.value = false;
                                }
                              }
                            },
                            style: AppTextstyle.whitemid,
                          ),
                          SizedBox(height: h / 90),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(onTap: (){

                              },
                                  child: Text("New Here? ", style: AppTextstyle.blackmid)),
                              GestureDetector(
                                onTap: () => Get.toNamed('/user-signup-screen', arguments: {'userType': userType}),
                                child: Text("Sign Up", style: AppTextstyle.primarysmall),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Full-screen loading overlay
          Obx(() {
            return isLoading.value
                ? Container(
              color: Colors.black.withOpacity(0.5),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            )
                : const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
