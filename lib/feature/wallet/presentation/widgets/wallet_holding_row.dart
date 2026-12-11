import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/wallet_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/wallet/data/models/wallet_holding_view.dart';
import 'package:gecko/feature/wallet/presentation/widgets/wallet_coin_icon.dart';
import 'package:material_ui/material_ui.dart';

class WalletHoldingRow extends StatelessWidget {
  const WalletHoldingRow({
    super.key,
    required this.holding,
    required this.onTap,
    required this.currencyCode,
    required this.inrPerUsd,
  });

  final WalletHoldingView holding;
  final VoidCallback onTap;
  final String currencyCode;
  final double? inrPerUsd;

  @override
  Widget build(BuildContext context) {
    final coin = holding.coin;
    final changeColor = WalletController.changeColor(
      context,
      coin.priceChangePercentage24h,
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: SizedBox(
        height: 62.h,
        child: Row(
          children: [
            WalletCoinIcon(
              coin: coin,
              fallbackColor: WalletController.iconColor(coin.id),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coin.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.titleSmall?.copyWith(
                      color: context.color.onPrimary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    WalletController.formatQuantity(
                      holding.quantity,
                      coin.symbol,
                    ),
                    style: context.textStyles.bodySmall?.copyWith(
                      color: context.color.onSecondary,
                      fontSize: 10.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  WalletController.formatCurrency(
                    holding.marketValue,
                    currencyCode: currencyCode,
                    sourceCurrency: coin.quoteCurrency.toUpperCase(),
                    inrPerUsd: inrPerUsd,
                  ),
                  style: context.textStyles.titleSmall?.copyWith(
                    color: context.color.onPrimary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  WalletController.formatChange(coin.priceChangePercentage24h),
                  style: context.textStyles.bodySmall?.copyWith(
                    color: changeColor,
                    fontSize: 10.sp,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
