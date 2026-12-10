import 'package:gecko/core/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

class LightTheme {
  LightTheme._();

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      scaffoldBackgroundColor: AppColor.lightBackground,

      colorScheme: ColorScheme.light(
        primary: AppColor.lightPrimary,
        onPrimary: AppColor.lightTextPrimary,
        onPrimaryFixed: AppColor.lightTextPrimary,
        onPrimaryFixedVariant: AppColor.lightOnPrimary,
        secondary: AppColor.lightTextSecondary,
        onSecondary: AppColor.lightUnSelectedText,
        tertiary: AppColor.lightlineGreen,
        onTertiary: AppColor.lightlineRed,
        onTertiaryContainer: AppColor.lightCardWhite,
        onSecondaryContainer: AppColor.lightonCardColor,
        tertiaryContainer: AppColor.lightineColor,
        onTertiaryFixed: AppColor.lightcommentColor
      ),
    );
  }
}
