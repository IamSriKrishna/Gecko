import 'package:gecko/core/theme/dark_theme.dart';
import 'package:gecko/core/theme/light_theme.dart';
import 'package:material_ui/material_ui.dart';

class Apptheme {
  Apptheme._();

  static ThemeData get light => LightTheme.theme;

  static ThemeData get dark => DarkTheme.theme;
}
