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
import 'package:gecko/feature/market/presentation/widgets/market_overview_skeleton.dart';
import 'package:gecko/feature/market/presentation/widgets/market_sentiment_banner.dart';
import 'package:material_ui/material_ui.dart';

class MarketOverviewSection extends StatelessWidget {
  const MarketOverviewSection({
    super.key,
    required this.currencyCode,
    required this.onCurrencyChanged,
  });

  final String currencyCode;
  final ValueChanged<String?> onCurrencyChanged;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketOverviewBloc, MarketOverviewState>(
      builder: (context, state) {
        final overview = state.overview;
        final exchangeRate = overview?.inrPerUsd;
        final currencyHeader = Row(
          children: [
            Expanded(
              child: Text(
                'Market overview',
                style: context.textStyles.titleLarge?.copyWith(
                  color: context.color.onPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              decoration: BoxDecoration(
                color: context.color.onSecondaryContainer,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  elevation: context.theme.brightness == Brightness.dark
                      ? 0
                      : 8,
                  value: currencyCode,
                  borderRadius: BorderRadius.circular(12.r),
                  dropdownColor: context.color.onSecondaryContainer,
                  style: context.textStyles.labelLarge?.copyWith(
                    color: context.color.onPrimary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  items: const [
                    DropdownMenuItem(value: 'USD', child: Text('USD  \$')),
                    DropdownMenuItem(value: 'INR', child: Text('INR  ₹')),
                  ],
                  onChanged: onCurrencyChanged,
                ),
              ),
            ),
          ],
        );

        if (overview == null &&
            (state.status == MarketOverviewStatus.initial ||
                state.status == MarketOverviewStatus.loading)) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              currencyHeader,
              SizedBox(height: 12.h),
              const MarketOverviewSkeleton(),
            ],
          );
        }

        final sentimentColor = overview == null
            ? context.color.tertiary
            : MarketController.sentimentColor(context, overview.fearGreedValue);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            currencyHeader,
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: MarketMetricCard(
                    label: 'Market cap',
                    value: overview == null
                        ? '—'
                        : MarketController.compactCurrency(
                            overview.marketCapUsd,
                            currencyCode: currencyCode,
                            inrPerUsd: exchangeRate,
                          ),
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
                        : MarketController.compactCurrency(
                            overview.volume24hUsd,
                            currencyCode: currencyCode,
                            inrPerUsd: exchangeRate,
                          ),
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
                marketCap: MarketController.compactCurrency(
                  overview.defiMarketCapUsd,
                  currencyCode: currencyCode,
                  inrPerUsd: exchangeRate,
                ),
                volume: MarketController.compactCurrency(
                  overview.defiVolume24hUsd,
                  currencyCode: currencyCode,
                  inrPerUsd: exchangeRate,
                ),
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
