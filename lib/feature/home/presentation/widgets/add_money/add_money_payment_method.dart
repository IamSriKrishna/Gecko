import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class AddMoneyPaymentMethod extends StatelessWidget {
  const AddMoneyPaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.color.onSecondaryContainer,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              color: context.color.onTertiaryContainer,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Icon(
              Icons.credit_card_rounded,
              color: context.color.onPrimary,
              size: 21.r,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Payment method',
                  style: context.textStyles.bodySmall?.copyWith(
                    color: context.color.onSecondary,
                    fontSize: 11.sp,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  'Demo Visa  ••••  4242',
                  style: context.textStyles.titleSmall?.copyWith(
                    color: context.color.onPrimary,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.check_circle_rounded,
            color: context.color.secondary,
            size: 20.r,
          ),
        ],
      ),
    );
  }
}
