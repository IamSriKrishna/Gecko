import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/common/app_image_key.dart';
import 'package:gecko/core/fonts/app_text.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/switch_theme_btn.dart';
import 'package:gecko/core/widgets/widget_space.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppbar extends StatelessWidget {
  final String title;
  final bool isSubTitle;
  const new({super.key, this.title = AppText.appName, this.isSubTitle = false});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.textStyles.titleMedium?.copyWith(fontSize: 22.sp),
          ),
          !isSubTitle
              ? SizedBox.shrink()
              : Text(
                  "Make your next move.",
                  style: context.textStyles.bodySmall?.copyWith(
                    color: context.color.onSecondary,
                  ),
                ),
        ],
      ),
      actions: [
        SwitchThemeBtn(),
        WidgetSpace(width: 5.h),
        Container(
          height: 40.h,
          padding: EdgeInsets.all(15),
          width: 40.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.color.onTertiaryContainer,
          ),
          child: Image.asset(
            AppImageKey.notification,
            color: context.color.onPrimary,
            height: 20.h,
            fit: BoxFit.cover,
            width: 20.w,
          ),
        ),
      ],
    );
  }
}
