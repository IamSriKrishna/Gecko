import 'package:gecko/core/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

class DarkTheme {
  DarkTheme._();

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      scaffoldBackgroundColor: AppColor.darkBackground,

      colorScheme: ColorScheme.dark(
        primary: AppColor.darkPrimary,
        onPrimary: AppColor.darkTextPrimary,
        onPrimaryFixedVariant: AppColor.darkPrimary,
        onPrimaryFixed: AppColor.darkPrimary,
        secondary: AppColor.darkTextSecondary,
        tertiaryContainer: AppColor.darklineColor,
        onSecondary: AppColor.darkUnSelectedText,
        tertiary: AppColor.darklineGreen,
        onTertiaryContainer: AppColor.darkonCardColor,
        onSecondaryContainer: AppColor.darkonCardColor,
        onTertiary: AppColor.darklineRed,
        onTertiaryFixed: AppColor.darkcommentColor
      ),
    );
  }
}
