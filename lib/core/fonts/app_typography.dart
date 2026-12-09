import 'package:gecko/core/fonts/fonts_family.dart';
import 'package:material_ui/material_ui.dart';

class AppTypography {
  AppTypography._();

  static const TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontFamily: FontsFamily.headingFont,
      fontWeight: FontWeight.w700,
    ),
    displayMedium: TextStyle(
      fontFamily: FontsFamily.headingFont,
      fontWeight: FontWeight.w600,
    ),
    headlineLarge: TextStyle(
      fontFamily: FontsFamily.headingFont,
      fontWeight: FontWeight.w700,
    ),
    headlineMedium: TextStyle(
      fontFamily: FontsFamily.headingFont,
      fontWeight: FontWeight.w600,
    ),
    headlineSmall: TextStyle(
      fontFamily: FontsFamily.headingFont,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(
      fontFamily: FontsFamily.headingFont,
      fontWeight: FontWeight.w600,
    ),

    titleMedium: TextStyle(
      fontFamily: FontsFamily.primaryFont,
      fontWeight: FontWeight.w600,
    ),
    titleSmall: TextStyle(
      fontFamily: FontsFamily.primaryFont,
      fontWeight: FontWeight.w500,
    ),
    bodyLarge: TextStyle(
      fontFamily: FontsFamily.primaryFont,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      fontFamily: FontsFamily.primaryFont,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      fontFamily: FontsFamily.primaryFont,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontFamily: FontsFamily.primaryFont,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: TextStyle(
      fontFamily: FontsFamily.primaryFont,
      fontWeight: FontWeight.w500,
    ),
    labelSmall: TextStyle(
      fontFamily: FontsFamily.primaryFont,
      fontWeight: FontWeight.w500,
    ),
  );
}
