import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/fonts/app_text.dart';
import 'package:gecko/core/widgets/credit_card_chip.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardCreditCardHeader extends StatelessWidget {
  const OnBoardCreditCardHeader({required this.foreground, super.key});

  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 28.r,
          height: 28.r,
          decoration: BoxDecoration(
            color: foreground.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: foreground.withValues(alpha: 0.2)),
          ),
          child: Icon(
            Icons.account_balance_wallet_outlined,
            size: 16.r,
            color: foreground,
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          AppText.appName.toUpperCase(),
          style: TextStyle(
            color: foreground,
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
        ),
        const Spacer(),
        Icon(Icons.contactless, size: 21.r, color: foreground),
        SizedBox(width: 10.w),
        const CreditCardChip(),
      ],
    );
  }
}
