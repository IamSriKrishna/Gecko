import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

extension ContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get color => theme.colorScheme;

  TextTheme get textStyles => theme.textTheme;

  double get screenWidth => 1.sw;

  double get screenHeight => 1.sh;

  bool get isSmallScreen => screenWidth < 360;
}
