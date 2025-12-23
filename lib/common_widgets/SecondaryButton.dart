import 'package:flutter/material.dart';

import '../helpers/responsive.dart';

class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? textColor;
  final Color? borderColor;
  final Widget? child;

  const SecondaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.textColor,
    this.borderColor,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);

    return SizedBox(
      width: double.infinity,
      height: responsive.height(0.06),
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(responsive.radiusLarge()),
          ),
          foregroundColor: Colors.white,
        ),
        child:
            child ??
            Text(
              text,
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontSize: responsive.fontLarge(),
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
      ),
    );
  }
}
