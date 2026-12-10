import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class DemoTransactionIntro extends StatelessWidget {
  final String heading;
  final String description;

  const DemoTransactionIntro({
    super.key,
    required this.heading,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'DEMO TRANSACTION',
          style: context.textStyles.labelMedium?.copyWith(
            color: context.color.secondary,
            fontSize: 10.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 10.h),
        Text(
          heading,
          style: context.textStyles.headlineMedium?.copyWith(
            color: context.color.onPrimary,
            fontSize: 28.sp,
            height: 1.25,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          description,
          style: context.textStyles.bodyMedium?.copyWith(
            color: context.color.onSecondary,
            fontSize: 13.sp,
          ),
        ),
      ],
    );
  }
}
