import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class MarketMetricCard extends StatelessWidget {
  const MarketMetricCard({
    super.key,
    required this.label,
    required this.value,
    required this.change,
    required this.isPositive,
  });

  final String label;
  final String value;
  final String change;
  final bool isPositive;

  @override
  Widget build(BuildContext context) {
    final changeColor = isPositive
        ? context.color.tertiary
        : context.color.onTertiary;

    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 12.w, 12.h),
      decoration: BoxDecoration(
        color: context.color.onSecondaryContainer,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.textStyles.bodySmall?.copyWith(
              color: context.color.onSecondary,
              fontSize: 11.sp,
            ),
          ),
          SizedBox(height: 8.h),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: context.textStyles.titleLarge?.copyWith(
                color: context.color.onPrimary,
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(height: 7.h),
          Row(
            children: [
              Icon(
                isPositive
                    ? Icons.north_east_rounded
                    : Icons.south_east_rounded,
                color: changeColor,
                size: 12.r,
              ),
              SizedBox(width: 4.w),
              Flexible(
                child: Text(
                  '$change today',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.labelSmall?.copyWith(
                    color: changeColor,
                    fontSize: 10.sp,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
