import 'package:flow_talk/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

class AppTheme{

  static _border([Color color = AppPallete.greyColor]) => OutlineInputBorder(
    borderSide: BorderSide(
      width: 2,
      color: color,
    ),
    borderRadius: BorderRadius.circular(10),
  );


  static final lightThemeMode= ThemeData.light().copyWith(
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 50),
        backgroundColor: AppPallete.pinkColor, // Outlined border
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
        hintStyle: const TextStyle(
            color: AppPallete.lightBlack,
        ),
      contentPadding: const EdgeInsets.all(17),
      enabledBorder: _border(),
      focusedBorder: _border(AppPallete.gradient1),
      errorBorder: _border(AppPallete.errorColor),
      disabledBorder: _border(),
    ),
  );
}