import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/market_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_bloc.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_state.dart';
import 'package:gecko/feature/market/presentation/widgets/market_defi_summary.dart';
import 'package:gecko/feature/market/presentation/widgets/market_error_message.dart';
import 'package:gecko/feature/market/presentation/widgets/market_loading_message.dart';
import 'package:gecko/feature/market/presentation/widgets/market_metric_card.dart';
import 'package:gecko/feature/market/presentation/widgets/market_sentiment_banner.dart';
import 'package:material_ui/material_ui.dart';

class MarketOverviewSection extends StatelessWidget {
  const MarketOverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketOverviewBloc, MarketOverviewState>(
      builder: (context, state) {
        final overview = state.overview;
        final sentimentColor = overview == null
            ? context.color.tertiary
            : MarketController.sentimentColor(context, overview.fearGreedValue);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: MarketMetricCard(
                    label: 'Market cap',
                    value: overview == null
                        ? '—'
                        : MarketController.compactUsd(overview.marketCapUsd),
                    change: overview == null
                        ? '—'
                        : MarketController.percent(
                            overview.marketCapChange24hPercent.abs(),
                          ),
                    isPositive: (overview?.marketCapChange24hPercent ?? 0) >= 0,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: MarketMetricCard(
                    label: '24h volume',
                    value: overview == null
                        ? '—'
                        : MarketController.compactUsd(overview.volume24hUsd),
                    change: overview == null
                        ? '—'
                        : MarketController.percent(
                            overview.volumeChange24hPercent.abs(),
                          ),
                    isPositive: (overview?.volumeChange24hPercent ?? 0) >= 0,
                  ),
                ),
              ],
            ),
            SizedBox(height: 18.h),
            if (overview != null)
              MarketSentimentBanner(
                value: overview.fearGreedValue,
                label: MarketController.sentimentLabel(
                  overview.fearGreedSentiment,
                ),
                accentColor: sentimentColor,
              )
            else if (state.status == MarketOverviewStatus.failure)
              MarketErrorMessage(
                message:
                    state.errorMessage ?? 'Unable to load market overview.',
                onRetry: () => MarketController.retryOverview(context),
              )
            else
              const MarketLoadingMessage(message: 'Loading market sentiment…'),
            if (overview != null) ...[
              SizedBox(height: 12.h),
              MarketDefiSummary(
                marketCap: MarketController.compactUsd(
                  overview.defiMarketCapUsd,
                ),
                volume: MarketController.compactUsd(overview.defiVolume24hUsd),
                dominance: MarketController.percent(
                  overview.defiDominancePercent,
                ),
                topCoin: overview.topDefiCoinName,
                topCoinDominance: MarketController.percent(
                  overview.topDefiCoinDominancePercent,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
