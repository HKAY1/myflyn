import 'package:get/get.dart';
import 'package:myflyn/src/view/campaign/campaign.dart';
import 'package:myflyn/src/view/homepage/home_page.dart';
import 'package:myflyn/src/view/my_information/basic_information/basic_information.dart';
import 'package:myflyn/src/view/my_information/my_information.dart';
import 'package:myflyn/src/view/my_information/set_password/set_password.dart';
import 'package:myflyn/src/view/splash/splash_screen.dart';

class Navigation {
  static const String splashScreen = '/';
  static const String homepage = '/home-page';
  static const String myInformation = '/my-information';
  static const String basicInformation = '/basic-information';
  static const String setPassword = '/set-password';
  static const String campaign = '/campagin';

  static final pages = [
    GetPage(
      name: splashScreen,
      page: () => const SplashScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 100),
    ),
    GetPage(
      name: homepage,
      page: () => const HomePage(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 100),
    ),
    GetPage(
      name: myInformation,
      page: () => const MyInformation(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 100),
    ),
    GetPage(
      name: basicInformation,
      page: () => const BasicInformation(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 100),
    ),
    GetPage(
      name: setPassword,
      page: () => const SetPassword(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 100),
    ),
    GetPage(
      name: campaign,
      page: () => const Campaign(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 100),
    ),
  ];

  static void navigateTo(String route) {
    Get.toNamed(route);
  }

  static void navigateOff(String route) {
    Get.offNamed(route);
  }

  static void navigateOffAll(String route) {
    Get.offAllNamed(route);
  }

  static void back() {
    Get.back();
  }
}
