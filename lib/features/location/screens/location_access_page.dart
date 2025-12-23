import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onboarding_app/common_widgets/SecondaryButton.dart';

import '../../../common_widgets/custom_title_subtitle.dart';
import '../../../common_widgets/primary_button.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../../helpers/responsive.dart';
import '../controller/location_controller.dart';

class LocationAccessPage extends StatelessWidget {
  const LocationAccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    final LocationController controller = Get.put(LocationController());
    final responsive = Responsive.of(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: responsive.paddingLarge()),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTitleSubtitle(
                title: AppStrings.welcomeTitle,
                subtitle: AppStrings.welcomeDesc,
                crossAxisAlignment: CrossAxisAlignment.center,
              ),

              responsive.vSpace(0.09),
              Center(
                child: Image.asset(
                  "assets/images/welcome.jpg",
                  width: responsive.width(0.8),
                  height: responsive.height(0.23),
                  fit: BoxFit.cover,
                ),
              ),

              responsive.vSpace(0.10),

              _buildLocationButton(controller, responsive),

              responsive.vSpace(0.02),

              _buildGoToHomeButton(controller, responsive),
            ],
          ),
        ),
      ),
    );
  }

  /// location button widget
  Widget _buildLocationButton(
    LocationController controller,
    Responsive responsive,
  ) {
    return Obx(() {
      final isLoading = controller.isLoading.value;
      final locationText = controller.location.value;

      return SecondaryButton(
        text: isLoading ? "" : locationText,
        onPressed: isLoading
            ? () {}
            : () {
                if (locationText == "Permission Denied" ||
                    locationText == "Could not fetch location") {
                  controller.retryPermission();
                }
              },
        child: isLoading
            ? SizedBox(
                height: responsive.iconSmall(),
                width: responsive.iconSmall(),
                child: const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : null,
      );
    });
  }

  /// home button widget
  Widget _buildGoToHomeButton(
    LocationController controller,
    Responsive responsive,
  ) {
    return Obx(() {
      final locationText = controller.location.value;

      bool canGoHome =
          locationText != "Fetching..." &&
          locationText != "Permission Denied" &&
          locationText != "Could not fetch location";

      return PrimaryButton(
        text: AppStrings.goToHome,
        onPressed: canGoHome ? controller.goToHome : () => _showErrorSnackbar(),
      );
    });
  }

  // snakbar messege widget
  void _showErrorSnackbar() {
    Get.snackbar(
      AppStrings.locationRequiredTitle,
      AppStrings.locationRequiredDesc,
      backgroundColor: Colors.redAccent,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(15),
    );
  }
}
