import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class DemoTransactionAmount extends StatelessWidget {
  final String label;
  final String amount;
  final String detail;

  const DemoTransactionAmount({
    super.key,
    required this.label,
    required this.amount,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: context.textStyles.bodySmall?.copyWith(
            color: context.color.onSecondary,
            fontSize: 12.sp,
          ),
        ),
        SizedBox(height: 8.h),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            amount,
            style: context.textStyles.displaySmall?.copyWith(
              color: context.color.onPrimary,
              fontSize: 44.sp,
              height: 1.1,
              fontWeight: FontWeight.w700,
              letterSpacing: -1.5,
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          detail,
          style: context.textStyles.bodySmall?.copyWith(
            color: context.color.secondary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
