import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/app_color.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:material_ui/material_ui.dart';

class CoinTradeActions extends StatelessWidget {
  final HomeMarketWatchCoin coin;
  final VoidCallback onBuy;
  final VoidCallback onSell;

  const CoinTradeActions({
    super.key,
    required this.coin,
    required this.onBuy,
    required this.onSell,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 16.h),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildButton(
                  context,
                  label: 'Sell ${coin.symbol}',
                  isPrimary: false,
                  onPressed: onSell,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildButton(
                  context,
                  label: 'Buy ${coin.symbol}',
                  isPrimary: true,
                  onPressed: onBuy,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            'Market data is for illustrative purposes.',
            style: context.textStyles.bodySmall?.copyWith(
              color: context.color.onSecondary,
              fontSize: 10.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(
    BuildContext context, {
    required String label,
    required bool isPrimary,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: 50.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary
              ? context.color.primary
              : context.color.onSecondaryContainer,
          foregroundColor: isPrimary
              ? AppColor.darkBackground
              : context.color.onPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          textStyle: context.textStyles.titleSmall?.copyWith(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: Text(label),
      ),
    );
  }
}
