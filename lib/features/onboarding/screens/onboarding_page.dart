import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common_widgets/primary_button.dart';
import '../../../constants/app_colors.dart';
import '../../../helpers/responsive.dart';
import '../controller/on_boarding_controller.dart';
import '../widgets/onboarding_item_view.dart';
import '../widgets/page_indicator.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = Get.put(OnboardingController());
    final responsive = Responsive.of(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          top: false,
          child: Stack(
            children: [
              _pageViewWidget(controller, responsive),
              _skipButton(controller, responsive),
              _nextButtonWidget(controller, responsive),
            ],
          ),
        ),
      ),
    );
  }

  /// Page view widget
  Widget _pageViewWidget(
    OnboardingController controller,
    Responsive responsive,
  ) {
    return PageView.builder(
      controller: controller.pageController,
      itemCount: controller.pages.length,
      onPageChanged: controller.updateIndex,
      itemBuilder: (_, i) {
        final item = controller.pages[i];
        return OnboardingItemView(
          title: item.title,
          description: item.description,
          image: item.image,
        );
      },
    );
  }

  /// Skip Button widget
  Widget _skipButton(OnboardingController controller, Responsive responsive) {
    return Positioned(
      top: responsive.height(0.07),
      right: responsive.width(0.03),
      child: TextButton(
        onPressed: controller.finish,
        child: Text(
          "Skip",
          style: TextStyle(
            color: Colors.white,
            fontSize: responsive.fontLarge(),
          ),
        ),
      ),
    );
  }

  /// Next Button widget
  Widget _nextButtonWidget(
    OnboardingController controller,
    Responsive responsive,
  ) {
    return Positioned(
      bottom: responsive.height(0.08),
      left: responsive.width(0.05),
      right: responsive.width(0.05),
      child: Column(
        children: [
          Obx(
            () => PageIndicator(
              currentIndex: controller.currentIndex.value,
              count: controller.pages.length,
            ),
          ),
          SizedBox(height: responsive.height(0.03)),
          Obx(
            () => PrimaryButton(
              text: controller.currentIndex.value == controller.pages.length - 1
                  ? "Get Started"
                  : "Next",
              onPressed: controller.nextPage,
            ),
          ),
        ],
      ),
    );
  }
}
