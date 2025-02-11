import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:inloveandmercy/app/Policies/LicenseAgreement/views/license_agreement_view.dart';
import 'package:inloveandmercy/app/modules/PrivacyPolicy/views/privacy_policy_view.dart';
import 'package:inloveandmercy/app/modules/ReturnPolicy/views/return_policy_view.dart';
import 'package:inloveandmercy/app/modules/Termsandconditions/views/termsandconditions_view.dart';
import 'package:inloveandmercy/app/modules/allImamScreen/views/all_imam_screen_view.dart';
import 'package:inloveandmercy/app/modules/forgotpassword/views/forgotpassword_view.dart';
import 'package:inloveandmercy/app/modules/getStart/views/get_start_view.dart';
import 'package:inloveandmercy/app/modules/homeScreen/views/home_screen_view.dart';
import 'package:inloveandmercy/app/modules/otpinputscrenn/views/otpinputscrenn_view.dart';
import 'package:inloveandmercy/app/modules/splashScreen/views/splash_screen_view.dart';
import 'package:inloveandmercy/app/modules/userSignupScreen/views/user_signup_screen_view.dart';
import 'package:inloveandmercy/app/modules/usersigninscreen/views/usersigninscreen_view.dart';

import '../../navbar.dart';
import '../../notificationScreen.dart';
import '../modules/ImmamScreens/ProfileCreation/ImmamProfileCreation.dart';
import '../modules/ImmamScreens/navBar/ImmamNavBar/NavBaar.dart';
import '../modules/allChatScreen/views/all_chat_screen_view.dart';
import '../modules/userProfileDetailScreen/views/user_profile_detail_screen_view.dart';

final GoRouter router = GoRouter(
  initialLocation: 'user-signup-screen',
  routes: [
    GoRoute(
      path: '/splash-screen',
      builder: (context, state) => SplashScreenView(),
    ),
    GoRoute(
      path: '/home-screen',
      builder: (context, state) => HomeScreenView(),
    ),
    GoRoute(
      path: '/user-signup-screen',
      builder: (context, state) => UserSignupScreenView(),
    ),
    GoRoute(
      path: '/termsandconditions',
      builder: (context, state) => TermsandconditionsView(),
    ),
    GoRoute(
      path: '/privacy-policy',
      builder: (context, state) => PrivacyPolicyView(),
    ),
    GoRoute(
      path: '/license-agreement',
      builder: (context, state) => LicenseAgreementView(),
    ),
    GoRoute(
      path: '/return-policy',
      builder: (context, state) => ReturnPolicyView(),
    ),
    GoRoute(
      path: '/usersigninscreen',
      builder: (context, state) => UsersigninscreenView(),
    ),
    GoRoute(
      path: '/forgotpassword',
      builder: (context, state) => ForgotpasswordView(),
    ),
    GoRoute(
      path: '/otpinputscrenn',
      builder: (context, state) => OtpinputscrennView(),
    ),
    GoRoute(
      path: '/profile-creation-screen',
      builder: (context, state) => UserProfileDetailScreenView(),
    ),
    GoRoute(
      path: '/notification-screen',
      builder: (context, state) => NotificationScreen(),
    ),
    GoRoute(
      path: '/all-chat-screen',
      builder: (context, state) => AllChatScreenView(),
    ),
    GoRoute(
      path: '/all-imam-screen',
      builder: (context, state) => AllImamScreenView(),
    ),
    GoRoute(
      path: '/imam-navigation',
      builder: (context, state) => ImmamNavigationBar(),
    ),
    GoRoute(
      path: '/user-navigation',
      builder: (context, state) => CustomNavigationBar(),
    ),
    GoRoute(
      path: '/get-start',
      builder: (context, state) => GetStartView(),
    ),
    GoRoute(
      path: '/imam-profile-creation',
      builder: (context, state) => ImmamProfileCreationScreen(),
    ),
  ],
);
