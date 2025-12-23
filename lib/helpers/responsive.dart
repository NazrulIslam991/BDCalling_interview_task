import 'package:flutter/material.dart';

class Responsive {
  final BuildContext context;
  final Size size;
  final double textScaleFactor;

  Responsive._(this.context, this.size, this.textScaleFactor);

  static Responsive of(BuildContext context) {
    final media = MediaQuery.of(context);
    return Responsive._(context, media.size, media.textScaleFactor);
  }

  // Width & Height
  double width(double fraction) => size.width * fraction;
  double height(double fraction) => size.height * fraction;

  // Font sizes (adaptive)
  double fontSmall() => adaptiveFont(0.03);
  double fontMedium() => adaptiveFont(0.032);
  double fontLarge() => adaptiveFont(0.038);
  double fontXL() => adaptiveFont(0.060);

  double adaptiveFont(double fraction) {
    if (isTablet) return size.width * fraction * 1.2 / textScaleFactor;
    if (isPhone && size.width < 350) {
      return size.width * fraction * 0.9 / textScaleFactor;
    }
    return size.width * fraction / textScaleFactor;
  }

  // Padding
  double paddingSmall() => width(0.02);
  double paddingMedium() => width(0.03);
  double paddingLarge() => width(0.05);

  // Radius
  double radiusSmall() => width(0.02);
  double radiusMedium() => width(0.03);
  double radiusLarge() => width(0.05);

  // Icon sizes
  double iconSmall() => width(0.04);
  double iconMedium() => width(0.05);
  double iconLarge() => width(0.07);

  // Spacing helpers
  SizedBox vSpace(double fraction) => SizedBox(height: height(fraction));
  SizedBox hSpace(double fraction) => SizedBox(width: width(fraction));

  // Device type
  bool get isTablet => size.shortestSide >= 700;
  bool get isPhone => size.shortestSide < 700;

  // TextStyle helper
  TextStyle textStyle({
    double? fontSize,
    FontWeight fontWeight = FontWeight.normal,
    Color? color,
    double? height,
  }) {
    return TextStyle(
      fontSize: fontSize ?? fontMedium(),
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }
}
