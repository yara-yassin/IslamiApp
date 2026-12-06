import 'package:flutter/material.dart';

import '../colors/islamic_app_colors.dart';
import '../fonts/islami_app_fonts.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: IslamicAppColors.blackBgColor,
    primaryColor: IslamicAppColors.primaryColor,

    colorScheme: const ColorScheme.dark(
      primary: IslamicAppColors.primaryColor,
      secondary: IslamicAppColors.primaryColor,
      surface: IslamicAppColors.blackColor,
      onPrimary: IslamicAppColors.blackColor,
      onSecondary: IslamicAppColors.blackColor,
      onSurface: IslamicAppColors.whiteColor,
      outline: IslamicAppColors.greyColor,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: IslamicAppColors.transparentColor,
      foregroundColor: IslamicAppColors.whiteColor,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: IslamiAppFonts.font20W700Primary,
    ),

    textTheme: TextTheme(
      headlineLarge: IslamiAppFonts.font24W700Primary,
      headlineSmall: IslamiAppFonts.font12W700White,
      titleLarge: IslamiAppFonts.font20W700White,
      titleMedium: IslamiAppFonts.font16W700White,
      bodyLarge: IslamiAppFonts.font16W400White,
      bodyMedium: IslamiAppFonts.font14W700White,
      bodySmall: IslamiAppFonts.font12W700White,
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: IslamicAppColors.primaryColor,
      selectedItemColor: IslamicAppColors.whiteColor,
      unselectedItemColor: IslamicAppColors.blackColor,
      selectedLabelStyle: IslamiAppFonts.font12W700White,
      unselectedLabelStyle: const TextStyle(fontSize: 0),
      showSelectedLabels: true,
      showUnselectedLabels: false,
      elevation: 0,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: false,
      hintStyle: IslamiAppFonts.font16W700White,
      labelStyle: IslamiAppFonts.font16W700White,
      prefixIconColor: IslamicAppColors.primaryColor,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: IslamicAppColors.primaryColor,
          width: 2,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: IslamicAppColors.primaryColor,
          width: 2,
        ),
      ),
    ),

    iconTheme: const IconThemeData(color: IslamicAppColors.primaryColor),

    dividerTheme: const DividerThemeData(
      color: IslamicAppColors.primaryColor,
      thickness: 1,
    ),

    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: IslamicAppColors.primaryColor,
    ),

    useMaterial3: true,
  );
}
