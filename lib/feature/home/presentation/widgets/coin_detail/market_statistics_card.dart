import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/market_controller.dart';
import 'package:gecko/feature/home/presentation/widgets/coin_detail/market_statistic_item.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class MarketStatisticsCard extends StatelessWidget {
  final HomeMarketWatchCoin coin;
  final String currencyCode;
  final double? inrPerUsd;

  const MarketStatisticsCard({
    super.key,
    required this.coin,
    required this.currencyCode,
    required this.inrPerUsd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: context.color.onSecondaryContainer,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              MarketStatisticItem(
                label: 'Market cap',
                value: coin.marketCap == null
                    ? '—'
                    : MarketController.compactCurrency(
                        coin.marketCap!,
                        currencyCode: currencyCode,
                        inrPerUsd: inrPerUsd,
                        sourceCurrency: coin.quoteCurrency,
                      ),
              ),
              MarketStatisticItem(
                label: 'Volume (24h)',
                value: coin.volume24h == null
                    ? '—'
                    : MarketController.compactCurrency(
                        coin.volume24h!,
                        currencyCode: currencyCode,
                        inrPerUsd: inrPerUsd,
                        sourceCurrency: coin.quoteCurrency,
                      ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              MarketStatisticItem(
                label: 'Circulating supply',
                value: coin.circulatingSupply ?? '—',
              ),
              MarketStatisticItem(
                label: 'All-time high',
                value: coin.allTimeHigh == null
                    ? '—'
                    : MarketController.assetPrice(
                        coin.allTimeHigh,
                        currencyCode: currencyCode,
                        inrPerUsd: inrPerUsd,
                        sourceCurrency: coin.quoteCurrency,
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
