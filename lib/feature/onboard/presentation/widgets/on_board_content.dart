import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/widget_space.dart';


class OnBoardContent extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "MAKE YOUR NEXT MOVE",
            style: context.textStyles.titleMedium?.copyWith(
              color: context.color.onPrimaryFixed,
            ),
          ),
          WidgetSpace(height: 10.h),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "Your money.\n",
                  style: context.textStyles.headlineLarge?.copyWith(
                    fontSize: 38.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: "Your main era.",
                  style: context.textStyles.headlineLarge?.copyWith(
                    fontSize: 38.sp,
                    fontWeight: FontWeight.bold,
                    color: context.color.onPrimaryFixedVariant,
                  ),
                ),
              ],
            ),
          ),
          WidgetSpace(height: 10.h),
          Text(
            "Meet your portfolio. Follow the market.\nMake your next move with orbit.",
            style: context.textStyles.headlineMedium?.copyWith(
              color: context.color.onTertiaryFixed,
              fontSize: 16.sp
            ),
          ),
        ],
      ),
    );
  }
}
