import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_styles.dart';

class AppTheme {
  static OutlineInputBorder _border(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.whitebgColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryColor,
      primary: AppColors.primaryColor,
      error: AppColors.redColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.transparentColor,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.blackColor),
    ),

    // الخط بيتطبّق على كل ستايل هنا
    textTheme: GoogleFonts.ibmPlexSansArabicTextTheme(
      const TextTheme(
        headlineLarge: AppStyles.title,
        headlineMedium: AppStyles.sectionTitle,
        titleMedium: AppStyles.label,
        bodyMedium: AppStyles.subtitle,
        bodySmall: AppStyles.small,
        labelLarge: AppStyles.button,
      ),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.whiteColor,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.greyColor,
      selectedLabelStyle: AppStyles.tabLabel,
      unselectedLabelStyle: AppStyles.tabLabel,
    ),
    
        switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(AppColors.whiteColor),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColors.primaryColor.withAlpha(128);
        }
        return states.contains(WidgetState.selected)
            ? AppColors.primaryColor
            : AppColors.lineColor;
      }),
      trackOutlineColor:
          WidgetStateProperty.all(AppColors.transparentColor),
    ),

       snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.primaryDarkColor,
      contentTextStyle: AppStyles.button.copyWith(fontSize: 14),
      behavior: SnackBarBehavior.floating,
      insetPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.whiteColor,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: const TextStyle(color: AppColors.greyColor),
      border: _border(AppColors.lineColor),
      enabledBorder: _border(AppColors.lineColor),
      focusedBorder: _border(AppColors.primaryColor, 2),
      errorBorder: _border(AppColors.redColor),
      focusedErrorBorder: _border(AppColors.redColor, 2),
    ),
  );
}