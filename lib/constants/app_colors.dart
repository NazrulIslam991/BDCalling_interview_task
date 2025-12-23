import 'package:flutter/material.dart';

class AppColors {
  static const Color gradientEnd = Color(0xFF082257);
  static const Color gradientStart = Color(0xFF0B0024);

  static const Color primary = Color(0xFF6200EE);
  static const Color white = Colors.white;
  static const Color white70 = Colors.white70;

  static LinearGradient get backgroundGradient => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientEnd],
  );
}
