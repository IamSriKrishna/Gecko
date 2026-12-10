import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/app_color.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class SendCryptoIntro extends StatelessWidget {
  const SendCryptoIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 52.r,
          height: 52.r,
          decoration: BoxDecoration(
            color: context.color.primary,
            borderRadius: BorderRadius.circular(17.r),
          ),
          child: Icon(
            Icons.north_east_rounded,
            color: AppColor.darkBackground,
            size: 25.r,
          ),
        ),
        SizedBox(width: 14.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'TRANSFER CRYPTO',
                style: context.textStyles.labelSmall?.copyWith(
                  color: context.color.secondary,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Send crypto',
                style: context.textStyles.headlineSmall?.copyWith(
                  color: context.color.onPrimary,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
          decoration: BoxDecoration(
            color: context.color.onSecondaryContainer,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Text(
            'USDC',
            style: context.textStyles.labelMedium?.copyWith(
              color: context.color.onPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
