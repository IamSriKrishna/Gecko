import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/switch_theme_btn.dart';
import 'package:material_ui/material_ui.dart';

class MarketHeader extends StatelessWidget {
  const MarketHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Markets',
                style: context.textStyles.headlineSmall?.copyWith(
                  color: context.color.onPrimary,
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SwitchThemeBtn(),
          ],
        ),
        SizedBox(height: 8.h),
        Text(
          'A little perspective. A smarter move.',
          style: context.textStyles.bodySmall?.copyWith(
            color: context.color.onSecondary,
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }
}
