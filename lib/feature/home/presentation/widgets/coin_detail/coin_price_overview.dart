import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/widgets/coin_detail/coin_badge.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:material_ui/material_ui.dart';

class CoinPriceOverview extends StatelessWidget {
  final HomeMarketWatchCoin coin;
  final double? selectedChange;
  final String priceLabel;
  final String? formattedChangeLabel;
  final String periodDescription;
  final String unavailablePeriodLabel;
  final Color changeColor;

  const CoinPriceOverview({
    super.key,
    required this.coin,
    required this.selectedChange,
    required this.priceLabel,
    required this.formattedChangeLabel,
    required this.periodDescription,
    required this.unavailablePeriodLabel,
    required this.changeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CoinBadge(coin: coin),
            SizedBox(width: 12.w),
            Flexible(
              child: Text(
                priceLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.headlineMedium?.copyWith(
                  color: context.color.onPrimary,
                  fontSize: 34.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        if (selectedChange == null)
          Text(
            '$unavailablePeriodLabel change unavailable',
            style: context.textStyles.bodySmall?.copyWith(
              color: context.color.onSecondary,
              fontSize: 12.sp,
            ),
          )
        else
          Row(
            children: [
              Icon(
                selectedChange! < 0 ? Icons.arrow_downward : Icons.arrow_upward,
                size: 14.r,
                color: changeColor,
              ),
              SizedBox(width: 3.w),
              Text(
                formattedChangeLabel!,
                style: context.textStyles.bodyMedium?.copyWith(
                  color: changeColor,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                periodDescription,
                style: context.textStyles.bodySmall?.copyWith(
                  color: context.color.onSecondary,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
