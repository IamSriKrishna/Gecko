import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/widgets/coin_detail/market_statistics_card.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:material_ui/material_ui.dart';

class MarketStatisticsSection extends StatelessWidget {
  final HomeMarketWatchCoin coin;
  final String currencyCode;
  final double? inrPerUsd;

  const MarketStatisticsSection({
    super.key,
    required this.coin,
    required this.currencyCode,
    required this.inrPerUsd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Market statistics',
              style: context.textStyles.titleMedium?.copyWith(
                color: context.color.onPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            Icon(
              Icons.info_outline,
              size: 16.r,
              color: context.color.onSecondary,
            ),
          ],
        ),
        SizedBox(height: 12.h),
        MarketStatisticsCard(
          coin: coin,
          currencyCode: currencyCode,
          inrPerUsd: inrPerUsd,
        ),
      ],
    );
  }
}
