import 'package:flutter/material.dart';
import '../../core/utils/app_colors.dart';

class ThemeManager {
  static ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.primary,
    colorScheme: ColorScheme.light(secondary: AppColors.primary),
    scaffoldBackgroundColor: AppColors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.lightgreyColor,
      elevation: 0,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.defaultColor,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.grey.withOpacity(.6),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        overlayColor: WidgetStatePropertyAll(AppColors.primary),
        backgroundColor: const WidgetStatePropertyAll(AppColors.white),
        shadowColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
    ),
    brightness: Brightness.light,
    textTheme: TextTheme(
      displayLarge: TextStyle(color: AppColors.blackColor, fontSize: 28),
      headlineLarge: TextStyle(color: AppColors.blackColor, fontSize: 24),
      headlineMedium: TextStyle(color: AppColors.blackColor, fontSize: 20),
      headlineSmall: TextStyle(color: AppColors.blackColor, fontSize: 20),
      titleLarge: TextStyle(
        color: AppColors.blackColor,
        fontSize: 17,
        fontWeight: FontWeight.w800,
      ),
      titleMedium: TextStyle(color: AppColors.blackColor, fontSize: 16),
      titleSmall: TextStyle(color: AppColors.blackColor, fontSize: 14),
      bodyLarge: TextStyle(
        color: AppColors.blackColor,
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
      bodyMedium: TextStyle(color: AppColors.blackColor, fontSize: 14),
      bodySmall: TextStyle(color: AppColors.blackColor, fontSize: 12),
      labelLarge: TextStyle(color: AppColors.blackColor, fontSize: 20),
      labelMedium: TextStyle(color: AppColors.blackColor, fontSize: 16),
      labelSmall: TextStyle(color: AppColors.blackColor, fontSize: 10),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(color: AppColors.blackColor, fontSize: 12),
      labelStyle: TextStyle(color: AppColors.blackColor, fontSize: 14),
      fillColor: AppColors.white,
      filled: true,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primary),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primary),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
    ),

    timePickerTheme: TimePickerThemeData(
      dialBackgroundColor: AppColors.white,
      hourMinuteTextColor: AppColors.primary,
      hourMinuteColor: AppColors.primary.withOpacity(.1),
      dayPeriodColor: AppColors.grey.withOpacity(.2),
      dayPeriodTextColor: AppColors.primary,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    primaryColor: AppColors.white,
    colorScheme: ColorScheme.dark(secondary: AppColors.white),
    scaffoldBackgroundColor: AppColors.backgroundDarkMode,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.backgroundDarkMode,
      elevation: 0,
    ),
    brightness: Brightness.dark,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.defaultColor,
      elevation: 5,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        overlayColor: WidgetStatePropertyAll(AppColors.lightgreyColor),
        backgroundColor: WidgetStatePropertyAll(AppColors.primary),
        shadowColor: WidgetStatePropertyAll(AppColors.backgroundDarkMode),
        side: WidgetStatePropertyAll(BorderSide(color: AppColors.primary)),
      ),
    ),
    primaryColorDark: AppColors.backgroundDarkMode,
    textTheme: TextTheme(
      displayLarge: TextStyle(color: AppColors.defaultColor, fontSize: 28),
      headlineLarge: TextStyle(color: AppColors.defaultColor, fontSize: 24),
      headlineMedium: TextStyle(color: AppColors.defaultColor, fontSize: 20),
      headlineSmall: TextStyle(color: AppColors.defaultColor, fontSize: 20),
      titleLarge: TextStyle(
        color: AppColors.defaultColor,
        fontSize: 17,
        fontWeight: FontWeight.w800,
      ),
      titleMedium: TextStyle(color: AppColors.defaultColor, fontSize: 16),
      titleSmall: TextStyle(color: AppColors.defaultColor, fontSize: 14),
      bodyLarge: TextStyle(
        color: AppColors.defaultColor,
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
      bodyMedium: TextStyle(color: AppColors.defaultColor, fontSize: 14),
      bodySmall: TextStyle(color: AppColors.defaultColor, fontSize: 12),
      labelLarge: TextStyle(color: AppColors.defaultColor, fontSize: 20),
      labelMedium: TextStyle(color: AppColors.defaultColor, fontSize: 16),
      labelSmall: TextStyle(color: AppColors.defaultColor, fontSize: 10),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(color: AppColors.backgroundDarkMode, fontSize: 12),
      labelStyle: TextStyle(color: AppColors.backgroundDarkMode, fontSize: 14),
      fillColor: AppColors.white,
      filled: true,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primary),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primary),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
    ),
  );
}
