import 'package:flutter/material.dart';

import '../helpers/responsive.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Widget? child;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);

    return SizedBox(
      width: double.infinity,
      height: responsive.height(0.06),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(responsive.radiusLarge()),
          ),
        ),
        onPressed: onPressed,
        child:
            child ??
            Text(
              text,
              style: TextStyle(
                fontSize: responsive.fontLarge(),
                color: Colors.white,
              ),
            ),
      ),
    );
  }
}
