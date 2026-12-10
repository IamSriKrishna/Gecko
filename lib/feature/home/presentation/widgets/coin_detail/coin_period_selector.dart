import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class CoinPeriodSelector extends StatelessWidget {
  final List<String> periods;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const CoinPeriodSelector({
    super.key,
    required this.periods,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var index = 0; index < periods.length; index++)
          InkWell(
            onTap: () => onSelected(index),
            borderRadius: BorderRadius.circular(10.r),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: selectedIndex == index
                    ? context.color.onSecondaryContainer
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                periods[index],
                style: context.textStyles.bodySmall?.copyWith(
                  color: selectedIndex == index
                      ? context.color.primary
                      : context.color.onSecondary,
                  fontSize: 11.sp,
                  fontWeight: selectedIndex == index
                      ? FontWeight.w600
                      : FontWeight.w400,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
