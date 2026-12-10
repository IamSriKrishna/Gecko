import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class MarketWatchTab extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const MarketWatchTab({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: context.textStyles.labelMedium?.copyWith(
                color: isSelected
                    ? context.color.onPrimary
                    : context.color.onSecondary,
                fontSize: 12.sp,
              ),
            ),
            SizedBox(height: 6.h),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: 2.h,
              width: isSelected ? title.length * 6.4.w : 0,
              decoration: BoxDecoration(
                color: context.color.primary,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
