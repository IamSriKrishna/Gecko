import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/app_color.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class ExploreBitcoinFeatureCard extends StatelessWidget {
  const ExploreBitcoinFeatureCard({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.color.primary,
      borderRadius: BorderRadius.circular(24.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24.r),
        child: Padding(
          padding: EdgeInsets.fromLTRB(22.w, 22.h, 22.w, 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'THE BIG PICTURE',
                style: context.textStyles.labelSmall?.copyWith(
                  color: AppColor.darkBackground.withValues(alpha: 0.8),
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.2,
                ),
              ),
              SizedBox(height: 14.h),
              Text(
                'A small coin.\nA big idea.',
                style: context.textStyles.headlineMedium?.copyWith(
                  color: AppColor.darkBackground,
                  fontSize: 31.sp,
                  height: 1.12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.6,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'Get to know Bitcoin, the asset that started it all.',
                style: context.textStyles.bodySmall?.copyWith(
                  color: AppColor.darkBackground.withValues(alpha: 0.82),
                  fontSize: 12.sp,
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Discover Bitcoin',
                    style: context.textStyles.labelLarge?.copyWith(
                      color: AppColor.darkBackground,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(
                    Icons.north_east_rounded,
                    size: 16.r,
                    color: AppColor.darkBackground,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
