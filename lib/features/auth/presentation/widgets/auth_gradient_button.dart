import 'package:flutter/material.dart';
import '../../../../core/theme/app_pallete.dart';
import '../../../../core/utils/screen_size.dart';

class AuthGradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const AuthGradientButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
            color: AppPallete.whiteColor,
            fontSize: screenWidth(context) * 0.052,
            fontWeight: FontWeight.bold,
            shadows: const [
              Shadow(
                color: AppPallete.lightBlack,
                offset: Offset(1.5, 1.5),
                blurRadius: 1,
              )
            ]
        ),
      ),
    );
  }
}
