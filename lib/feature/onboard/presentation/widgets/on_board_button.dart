import 'package:gecko/core/router/route_key.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/app_color.dart';
import 'package:gecko/core/theme/context_extension.dart';

class OnBoardButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushReplacement(RouteKey.dashboard);
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 20.h),
        width: 345.sp,
        height: 56.sp,
        decoration: BoxDecoration(
          color: context.color.primary,
          borderRadius: BorderRadius.circular(26.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Let's Explore",
                style: context.textStyles.titleMedium?.copyWith(
                  color: AppColor.lightTextPrimary,
                ),
              ),
              Icon(Icons.arrow_forward, color: AppColor.lightTextPrimary),
            ],
          ),
        ),
      ),
    );
  }
}
