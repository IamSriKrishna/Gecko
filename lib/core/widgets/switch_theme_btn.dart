import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/bloc/theme_bloc.dart';
import 'package:gecko/core/bloc/theme_state.dart';
import 'package:gecko/core/common/app_image_key.dart';
import 'package:gecko/core/fonts/app_text.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class SwitchThemeBtn extends StatelessWidget {
  final bool isOnboard;
  const new({super.key, this.isOnboard = false});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final isDark = state.themeMode == ThemeMode.dark;

        return GestureDetector(
          onTap: () {
            context.read<ThemeBloc>().changeTheme(
              isDark ? ThemeMode.light : ThemeMode.dark,
            );
          },
          child: !isOnboard
              ? Container(
                  height: 40.h,
                  padding: EdgeInsets.all(15),
                  width: 40.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.color.onTertiaryContainer,
                  ),
                  child: Image.asset(
                    AppImageKey.theme,
                    color: context.color.onPrimary,
                    height: 20.h,
                    fit: BoxFit.cover,
                    width: 20.w,
                  ),
                )
              : Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.r),
                    color: context.color.onSecondaryContainer,
                  ),
                  child: Text(
                    isDark ? AppText.lightMode : AppText.darkMode,
                    style: context.textStyles.titleMedium,
                  ),
                ),
        );
      },
    );
  }
}
