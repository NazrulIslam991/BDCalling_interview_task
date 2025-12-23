import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constants/app_strings.dart';
import '../model/onboarding_model.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();
  var currentIndex = 0.obs;

  /// List of onboarding pages
  final List<OnboardingModel> pages = [
    OnboardingModel(
      title: AppStrings.onboardingTitle1,
      description: AppStrings.onboardingDesc1,
      image: "assets/gif/onboarding1_vdo.gif",
    ),
    OnboardingModel(
      title: AppStrings.onboardingTitle2,
      description: AppStrings.onboardingDesc2,
      image: "assets/gif/onboarding2_vdo.gif",
    ),
    OnboardingModel(
      title: AppStrings.onboardingTitle3,
      description: AppStrings.onboardingDesc3,
      image: "assets/gif/onboarding3_vdo.gif",
    ),
  ];

  /// Go to next page
  void nextPage() {
    if (currentIndex.value == pages.length - 1) {
      finish();
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Update current index
  void updateIndex(int index) {
    currentIndex.value = index;
  }

  /// Finish onboarding and go to location screen
  void finish() {
    Get.offNamed('location');
  }
}
