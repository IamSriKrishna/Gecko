import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/bloc/theme_bloc.dart';
import 'package:gecko/core/bloc/theme_state.dart';
import 'package:gecko/core/fonts/app_text.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardHeading extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppText.appName,
          style: context.textStyles.titleMedium?.copyWith(fontSize: 22.sp),
        ),

        BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) {
            final isDark = state.themeMode == ThemeMode.dark;

            return GestureDetector(
              onTap: () {
                context.read<ThemeBloc>().changeTheme(
                  isDark ? ThemeMode.light : ThemeMode.dark,
                );
              },
              child: Container(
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
        ),
      ],
    );
  }
}
