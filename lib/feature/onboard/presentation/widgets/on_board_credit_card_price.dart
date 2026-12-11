import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardCreditCardPrice extends StatelessWidget {
  const OnBoardCreditCardPrice({
    required this.initialPrice,
    required this.livePrice,
    required this.currency,
    required this.foreground,
    super.key,
  });

  final double initialPrice;
  final double livePrice;
  final String currency;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Expanded(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: initialPrice, end: livePrice),
            duration: const Duration(milliseconds: 2800),
            curve: Curves.easeInOutSine,
            builder: (context, value, child) => FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                NumberFormat('#,##0.00').format(value),
                maxLines: 1,
                style: TextStyle(
                  fontSize: 31.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.8,
                  color: foreground,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        SizedBox(
          width: 34.w,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: Text(
              currency,
              key: ValueKey(currency),
              maxLines: 1,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                color: foreground.withValues(alpha: 0.72),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
