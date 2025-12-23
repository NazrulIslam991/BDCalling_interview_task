import 'package:get/get.dart';
import 'package:onboarding_app/features/home/screens/home.dart';
import 'package:onboarding_app/features/location/screens/location_access_page.dart';
import 'package:onboarding_app/onboarding_app.dart';

class Routes {
  static final routes = [
    GetPage(name: '/', page: () => OnBoardingApp()),
    GetPage(name: '/location', page: () => LocationAccessPage()),
    GetPage(
      name: '/home',
      page: () => HomePage(selectedLoc: Get.arguments ?? "Location not found"),
    ),
  ];
}
