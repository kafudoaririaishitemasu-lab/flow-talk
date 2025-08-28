import 'package:flutter/material.dart';
import '../../../../core/theme/app_pallete.dart';
import '../../../../core/utils/screen_size.dart';

class TextWidget extends StatelessWidget {
  final String text;
  final bool center;
  final bool left;
  final bool right;

  const TextWidget({
    super.key,
    required this.text,
    this.center = false,
    this.left = false,
    this.right = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(screenHeight(context) * 0.007),
      child: Align(
        alignment: left
            ? Alignment.centerLeft
            : right
            ? Alignment.centerRight
            : Alignment.center,
        child: Text(
          text,
          style: const TextStyle(color: AppPallete.lightBlack),
        ),
      )
      //implement
    );
  }
}
