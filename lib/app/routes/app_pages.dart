import 'package:get/get.dart';

import '../modules/getStart/bindings/get_start_binding.dart';
import '../modules/getStart/views/get_start_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/splashScreen/bindings/splash_screen_binding.dart';
import '../modules/splashScreen/views/splash_screen_view.dart';
import '../modules/userSignupScreen/bindings/user_signup_screen_binding.dart';
import '../modules/userSignupScreen/views/user_signup_screen_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.GET_START;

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
      page: () =>  UserSignupScreenView(),
      binding: UserSignupScreenBinding(),
    ),
  ];
}
