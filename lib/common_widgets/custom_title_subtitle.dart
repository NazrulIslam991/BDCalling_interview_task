import 'package:flutter/material.dart';

import '../helpers/responsive.dart';

class CustomTitleSubtitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final CrossAxisAlignment crossAxisAlignment;

  const CustomTitleSubtitle({
    super.key,
    required this.title,
    required this.subtitle,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);

    final isCentered = crossAxisAlignment == CrossAxisAlignment.center;

    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Text(
          title,
          textAlign: isCentered ? TextAlign.center : TextAlign.start,
          style: responsive.textStyle(
            fontSize: responsive.fontXL(),
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: responsive.height(0.015)),
        Text(
          subtitle,
          textAlign: isCentered ? TextAlign.center : TextAlign.start,
          style: responsive.textStyle(
            fontSize: responsive.fontLarge(),
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}
