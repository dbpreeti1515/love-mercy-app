import 'package:get/get.dart';
import 'package:inloveandmercy/app/modules/MyScheduled/myScheduleCallScreen.dart';
import 'package:inloveandmercy/navbar.dart';

import '../../notificationScreen.dart';
import '../Policies/LicenseAgreement/bindings/license_agreement_binding.dart';
import '../Policies/LicenseAgreement/views/license_agreement_view.dart';
import '../modules/ImmamScreens/navBar/ImmamNavBar/NavBaar.dart';
import '../modules/PrivacyPolicy/bindings/privacy_policy_binding.dart';
import '../modules/PrivacyPolicy/views/privacy_policy_view.dart';
import '../modules/ReturnPolicy/bindings/return_policy_binding.dart';
import '../modules/ReturnPolicy/views/return_policy_view.dart';
import '../modules/Termsandconditions/bindings/termsandconditions_binding.dart';
import '../modules/Termsandconditions/views/termsandconditions_view.dart';
import '../modules/VerifyMobileScreen/bindings/verify_mobile_screen_binding.dart';
import '../modules/VerifyMobileScreen/views/verify_mobile_screen_view.dart';
import '../modules/acceptableuserpolicyscreen/bindings/acceptableuserpolicyscreen_binding.dart';
import '../modules/acceptableuserpolicyscreen/views/acceptableuserpolicyscreen_view.dart';
import '../modules/allChatScreen/bindings/all_chat_screen_binding.dart';
import '../modules/allChatScreen/views/all_chat_screen_view.dart';
import '../modules/allImamScreen/bindings/all_imam_screen_binding.dart';
import '../modules/allImamScreen/views/all_imam_screen_view.dart';
import '../modules/consentCookieBannerScreen/bindings/consent_cookie_banner_screen_binding.dart';
import '../modules/consentCookieBannerScreen/views/consent_cookie_banner_screen_view.dart';
import '../modules/disclaimerscreen/bindings/disclaimerscreen_binding.dart';
import '../modules/disclaimerscreen/views/disclaimerscreen_view.dart';
import '../modules/faceCaptureScreen/bindings/face_capture_screen_binding.dart';
import '../modules/faceCaptureScreen/views/face_capture_screen_view.dart';
import '../modules/forgotpassword/bindings/forgotpassword_binding.dart';
import '../modules/forgotpassword/views/forgotpassword_view.dart';
import '../modules/getStart/bindings/get_start_binding.dart';
import '../modules/getStart/views/get_start_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/homeScreen/bindings/home_screen_binding.dart';
import '../modules/homeScreen/views/home_screen_view.dart';
import '../modules/imammProfileDetailScreen/bindings/imamm_profile_detail_screen_binding.dart';
import '../modules/imammProfileDetailScreen/views/imamm_profile_detail_screen_view.dart';
import '../modules/likesProfile/interestShown.dart';
import '../modules/likesProfile/myLikes.dart';
import '../modules/myMatchesScreen/bindings/my_matches_screen_binding.dart';
import '../modules/myMatchesScreen/views/my_matches_screen_view.dart';
import '../modules/mySubcriptionScreen/bindings/my_subcription_screen_binding.dart';
import '../modules/mySubcriptionScreen/views/my_subcription_screen_view.dart';
import '../modules/otpinputscrenn/bindings/otpinputscrenn_binding.dart';
import '../modules/otpinputscrenn/views/otpinputscrenn_view.dart';
import '../modules/profileCreationScreen/bindings/profile_creation_screen_binding.dart';
import '../modules/profileCreationScreen/views/profile_creation_screen_view.dart';
import '../modules/profileVerifyBadgeScreen/bindings/profile_verify_badge_screen_binding.dart';
import '../modules/profileVerifyBadgeScreen/views/profile_verify_badge_screen_view.dart';
import '../modules/resetPasswordScreen/bindings/reset_password_screen_binding.dart';
import '../modules/resetPasswordScreen/views/reset_password_screen_view.dart';
import '../modules/scanGovtIdScreen/bindings/scan_govt_id_screen_binding.dart';
import '../modules/scanGovtIdScreen/views/scan_govt_id_screen_view.dart';
import '../modules/searchProfile/bindings/search_profile_binding.dart';
import '../modules/searchProfile/controllers/search_profile_controller.dart';
import '../modules/searchProfile/views/search_profile_view.dart';
import '../modules/selfieConfirmationScreen/bindings/selfie_confirmation_screen_binding.dart';
import '../modules/selfieConfirmationScreen/views/selfie_confirmation_screen_view.dart';
import '../modules/splashScreen/bindings/splash_screen_binding.dart';
import '../modules/splashScreen/views/splash_screen_view.dart';
import '../modules/userProfileDetailScreen/bindings/user_profile_detail_screen_binding.dart';
import '../modules/userProfileDetailScreen/views/user_profile_detail_screen_view.dart';
import '../modules/userSignupScreen/bindings/user_signup_screen_binding.dart';
import '../modules/userSignupScreen/views/user_signup_screen_view.dart';
import '../modules/usersigninscreen/bindings/usersigninscreen_binding.dart';
import '../modules/usersigninscreen/views/usersigninscreen_view.dart';
import '../modules/verifyYouridentityScreen/bindings/verify_youridentity_screen_binding.dart';
import '../modules/verifyYouridentityScreen/views/verify_youridentity_screen_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.GET_START,
      page: () => const GetStartView(),
      binding: GetStartBinding(),
    ),
    GetPage(
      name: _Paths.USER_SIGNUP_SCREEN,
      page: () => UserSignupScreenView(),
      binding: UserSignupScreenBinding(),
    ),
    GetPage(
      name: _Paths.TERMSANDCONDITIONS,
      page: () => const TermsandconditionsView(),
      binding: TermsandconditionsBinding(),
    ),
    GetPage(
      name: _Paths.PRIVACY_POLICY,
      page: () => const PrivacyPolicyView(),
      binding: PrivacyPolicyBinding(),
    ),
    GetPage(
      name: _Paths.LICENSE_AGREEMENT,
      page: () => LicenseAgreementView(),
      binding: LicenseAgreementBinding(),
    ),
    GetPage(
      name: _Paths.RETURN_POLICY,
      page: () => const ReturnPolicyView(),
      binding: ReturnPolicyBinding(),
    ),
    GetPage(
      name: _Paths.USERSIGNINSCREEN,
      page: () => UsersigninscreenView(),
      binding: UsersigninscreenBinding(),
    ),
    GetPage(
      name: _Paths.FORGOTPASSWORD,
      page: () => ForgotpasswordView(),
      binding: ForgotpasswordBinding(),
    ),
    GetPage(
      name: _Paths.OTPINPUTSCRENN,
      page: () => OtpinputscrennView(),
      binding: OtpinputscrennBinding(),
    ),
    GetPage(
      name: _Paths.ACCEPTABLEUSERPOLICYSCREEN,
      page: () => AcceptableuserpolicyscreenView(),
      binding: AcceptableuserpolicyscreenBinding(),
    ),
    GetPage(
      name: _Paths.CONSENT_COOKIE_BANNER_SCREEN,
      page: () => ConsentCookieBannerScreenView(),
      binding: ConsentCookieBannerScreenBinding(),
    ),
    GetPage(
      name: _Paths.DISCLAIMERSCREEN,
      page: () => DisclaimerscreenView(),
      binding: DisclaimerscreenBinding(),
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD_SCREEN,
      page: () => ResetPasswordScreenView(),
      binding: ResetPasswordScreenBinding(),
    ),
    GetPage(
      name: _Paths.VERIFY_MOBILE_SCREEN,
      page: () => VerifyMobileScreenView(),
      binding: VerifyMobileScreenBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_CREATION_SCREEN,
      page: () => ProfileCreationScreenView(),
      binding: ProfileCreationScreenBinding(),
    ),
    GetPage(
      name: _Paths.VERIFY_YOURIDENTITY_SCREEN,
      page: () => VerifyYouridentityScreenView(),
      binding: VerifyYouridentityScreenBinding(),
    ),
    GetPage(
      name: _Paths.SCAN_GOVT_ID_SCREEN,
      page: () => const ScanGovtIdScreenView(),
      binding: ScanGovtIdScreenBinding(),
    ),
    GetPage(
      name: _Paths.FACE_CAPTURE_SCREEN,
      page: () => const FaceCaptureScreenView(),
      binding: FaceCaptureScreenBinding(),
    ),
    GetPage(
      name: _Paths.SELFIE_CONFIRMATION_SCREEN,
      page: () => SelfieConfirmationScreenView(
        imagePath: '',
      ),
      binding: SelfieConfirmationScreenBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_VERIFY_BADGE_SCREEN,
      page: () => ProfileVerifyBadgeScreenView(),
      binding: ProfileVerifyBadgeScreenBinding(),
    ),
    GetPage(
      name: _Paths.HOME_SCREEN,
      page: () =>  HomeScreenView(),
      binding: HomeScreenBinding(),
    ),
    GetPage(
      name: _Paths.SEARCH_PROFILE,
      page: () => const SearchProfileView(),
      binding: BindingsBuilder(() {
        Get.put(SearchProfileController());
      }),    ),
    GetPage(
      name: _Paths.ALL_CHAT_SCREEN,
      page: () => CustomNavigationBar(initialIndex: 2),
      binding: AllChatScreenBinding(),
    ),
    GetPage(
      name: _Paths.ALL_IMAM_SCREEN,
      page: () =>  AllImamScreenView(),
      binding: AllImamScreenBinding(),
    ),
    GetPage(
      name: _Paths.MY_MATCHES_SCREEN,
      page: () => MyMatchesScreenView(
      ),
      binding: MyMatchesScreenBinding(),
    ),
    GetPage(
      name: _Paths.MY_LIKES_SCREEN,
      page: () => MyLikesScreenView(
      ),
      binding: MyMatchesScreenBinding(),
    ),
    GetPage(
      name: _Paths.USER_PROFILE_DETAIL_SCREEN,
      page: () => const UserProfileDetailScreenView(),
      binding: UserProfileDetailScreenBinding(),
    ),
    GetPage(
      name: _Paths.IMAMM_PROFILE_DETAIL_SCREEN,
      page: () => ImammProfileDetailScreenView(imamData: {}),
      binding: ImammProfileDetailScreenBinding(),
    ),
    GetPage(
      name: _Paths.MY_SUBCRIPTION_SCREEN,
      page: () =>  MySubcriptionScreenView(),
      binding: MySubcriptionScreenBinding(),
    ),
    GetPage(
      name: _Paths.MY_INTERESTSHOWN_SCREEN,
      page: () =>  Interestshown(),
      // binding: MySubcriptionScreenBinding(),
    ),
    GetPage(
      name: _Paths.MY_SCHEDULECALLSCREEN_SCREEN,
      page: () =>  MyScheduleCallScreen(),
      // binding: MySubcriptionScreenBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION_SCREEN,
      page: () => NotificationScreen(),
      // binding: MySubcriptionScreenBinding(),
    ),
    GetPage(
      name: _Paths.Imam_Nav_Bar,
      page: () => ImmamNavigationBar(initialIndex: 2),
      // binding: MySubcriptionScreenBinding(),
    ),
  ];
}
