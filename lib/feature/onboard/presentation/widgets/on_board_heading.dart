import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/bloc/theme_bloc.dart';
import 'package:gecko/core/bloc/theme_state.dart';
import 'package:gecko/core/fonts/app_text.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/switch_theme_btn.dart';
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

        SwitchThemeBtn(isOnboard: true,),
      ],
    );
  }
}
