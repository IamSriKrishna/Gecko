import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/home_wallet_card_controller.dart';
import 'package:gecko/core/fonts/app_text.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/credit_card_chip.dart';
import 'package:material_ui/material_ui.dart';

class HomeWalletCardHeader extends StatelessWidget {
  const HomeWalletCardHeader({
    required this.currencyCode,
    required this.isHidden,
    required this.foreground,
    required this.onCurrencyChanged,
    super.key,
  });

  final String currencyCode;
  final bool isHidden;
  final Color foreground;
  final ValueChanged<String?> onCurrencyChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Container(
              width: 27.r,
              height: 27.r,
              decoration: BoxDecoration(
                color: foreground.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: foreground.withValues(alpha: 0.2)),
              ),
              child: Icon(
                Icons.account_balance_wallet_outlined,
                size: 15.r,
                color: foreground,
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              AppText.appName.toUpperCase(),
              style: TextStyle(
                color: foreground,
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              ),
            ),
            const Spacer(),
            Icon(Icons.contactless, size: 20.r, color: foreground),
            SizedBox(width: 9.w),
            const CreditCardChip(),
          ],
        ),
        SizedBox(height: 4.h),
        Row(
          children: [
            Text(
              'BALANCE',
              style: TextStyle(
                color: foreground.withValues(alpha: 0.72),
                fontSize: 9.sp,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(width: 4.w),
            IconButton(
              tooltip: isHidden ? 'Show balance' : 'Hide balance',
              onPressed: () =>
                  HomeWalletCardController.toggleBalanceVisibility(context),
              visualDensity: VisualDensity.compact,
              constraints: BoxConstraints.tightFor(width: 30.r, height: 30.r),
              padding: EdgeInsets.zero,
              color: foreground.withValues(alpha: 0.85),
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  isHidden
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  key: ValueKey(isHidden),
                  size: 16.r,
                ),
              ),
            ),
            const Spacer(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 0.h),
              decoration: BoxDecoration(
                // color: foreground.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: currencyCode,
                  onChanged: onCurrencyChanged,
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: foreground,
                    size: 15.r,
                  ),
                  dropdownColor: context.theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(10.r),
                  style: TextStyle(
                    color: foreground,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                  ),
                  items: const [
                    DropdownMenuItem(value: 'USD', child: Text('USD')),
                    DropdownMenuItem(value: 'INR', child: Text('INR')),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
