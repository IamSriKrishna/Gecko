import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class SwapCoinQuote extends StatelessWidget {
  const SwapCoinQuote({super.key, required this.rateLabel});

  final String rateLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: context.color.onSecondaryContainer,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Text(
            'Current rate',
            style: context.textStyles.bodyMedium?.copyWith(
              color: context.color.onSecondary,
              fontSize: 12.sp,
            ),
          ),
          const Spacer(),
          Text(
            rateLabel,
            textAlign: TextAlign.end,
            style: context.textStyles.bodyMedium?.copyWith(
              color: context.color.onPrimary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
