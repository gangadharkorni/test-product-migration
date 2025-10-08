import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/design_system/themes/pj_colors_dark.dart';
import 'package:papa_johns/app/design_system/themes/pj_colors_light.dart';

abstract class PJThemes {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: PJColors.scaffoldBackgroundColor.lightColor,
    dialogTheme: DialogThemeData(backgroundColor: PJColors.dialogBackgroundColor.lightColor),
    colorScheme: PJColorSchemes.lightScheme,
    extensions: [PJColorsLight()],
    datePickerTheme: DatePickerThemeData(
      backgroundColor: PJColors.scaffoldBackgroundColor.lightColor,
      headerBackgroundColor: PJColors.primary.lightColor,
      headerForegroundColor: PJColors.onPrimary.lightColor,
    ),
    fontFamily: PJFont.papaSans.fontFamily
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: PJColors.scaffoldBackgroundColor.darkColor,
    dialogTheme: DialogThemeData(backgroundColor: PJColors.dialogBackgroundColor.darkColor),
    colorScheme: PJColorSchemes.darkScheme,
    extensions: [PJColorsDark()],
    datePickerTheme: DatePickerThemeData(
      backgroundColor: PJColors.scaffoldBackgroundColor.darkColor,
      headerBackgroundColor: PJColors.primary.darkColor,
      headerForegroundColor: PJColors.onPrimary.darkColor,
    ),
  );
}
