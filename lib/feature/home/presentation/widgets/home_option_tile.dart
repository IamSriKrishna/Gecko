import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/widget_space.dart';
import 'package:material_ui/material_ui.dart';

class HomeOptionTile extends StatelessWidget {
  final String image;
  final String title;
  final VoidCallback? onTap;

  const HomeOptionTile({
    super.key,
    required this.image,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: onTap != null,
      label: title,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              Container(
                height: 46.h,
                width: 46.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  color: context.color.onTertiaryContainer,
                ),
                child: Center(
                  child: Image.asset(
                    image,
                    height: 22.h,
                    width: 22.w,
                    color: context.color.onPrimary,
                  ),
                ),
              ),
              WidgetSpace(height: 10.h),
              Text(
                title,
                style: context.textStyles.titleMedium?.copyWith(
                  fontSize: 12.sp,
                  color: context.color.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
