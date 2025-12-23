import 'package:flutter/material.dart';

import '../../../common_widgets/custom_title_subtitle.dart';
import '../../../helpers/responsive.dart';

class OnboardingItemView extends StatelessWidget {
  final String title;
  final String description;
  final String image;

  const OnboardingItemView({
    super.key,
    required this.title,
    required this.description,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);

    return Column(
      children: [
        Expanded(
          flex: 4,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(responsive.radiusLarge()),
              bottomRight: Radius.circular(responsive.radiusLarge()),
            ),
            child: Image.asset(
              image,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),

        Expanded(
          flex: 4,
          child: Padding(
            padding: EdgeInsets.all(responsive.paddingLarge()),
            child: CustomTitleSubtitle(
              title: title,
              subtitle: description,
              crossAxisAlignment: CrossAxisAlignment.start,
            ),
          ),
        ),
      ],
    );
  }
}
