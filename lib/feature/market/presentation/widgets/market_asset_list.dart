import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/market_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:gecko/feature/market/presentation/widgets/market_asset_row.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_bloc.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_state.dart';
import 'package:gecko/feature/market/presentation/widgets/market_error_message.dart';
import 'package:gecko/feature/market/presentation/widgets/market_loading_message.dart';
import 'package:material_ui/material_ui.dart';

class MarketAssetList extends StatelessWidget {
  const MarketAssetList({super.key, required this.currencyCode});

  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketOverviewBloc, MarketOverviewState>(
      builder: (context, overviewState) =>
          BlocBuilder<MarketWatchBloc, MarketWatchState>(
            builder: (context, state) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'All assets',
                        style: context.textStyles.titleLarge?.copyWith(
                          color: context.color.onPrimary,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      'Price / 24h',
                      style: context.textStyles.bodySmall?.copyWith(
                        color: context.color.onSecondary,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                switch (state.status) {
                  MarketWatchStatus.initial || MarketWatchStatus.loading =>
                    const MarketLoadingMessage(message: 'Loading assets…'),
                  MarketWatchStatus.failure => MarketErrorMessage(
                    message: state.errorMessage ?? 'Unable to load assets.',
                    onRetry: () => MarketController.retryAssets(context),
                  ),
                  MarketWatchStatus.success when state.coins.isEmpty =>
                    const MarketLoadingMessage(
                      message: 'No assets available right now.',
                    ),
                  MarketWatchStatus.success => Column(
                    children: [
                      for (final coin in state.coins)
                        MarketAssetRow(
                          coin: coin,
                          priceLabel: MarketController.assetPrice(
                            coin.currentPrice,
                            currencyCode: currencyCode,
                            sourceCurrency: coin.quoteCurrency.toUpperCase(),
                            inrPerUsd: overviewState.overview?.inrPerUsd,
                          ),
                          changeLabel: MarketController.signedPercent(
                            coin.priceChangePercentage24h,
                          ),
                          changeColor: MarketController.changeColor(
                            context,
                            coin.priceChangePercentage24h,
                          ),
                          iconColor: MarketController.iconColor(coin.id),
                          onTap: () =>
                              MarketController.openCoinDetails(context, coin),
                        ),
                    ],
                  ),
                },
              ],
            ),
          ),
    );
  }
}
