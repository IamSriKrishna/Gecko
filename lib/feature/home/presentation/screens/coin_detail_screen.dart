import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/coin_detail_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:gecko/feature/home/presentation/widgets/coin_detail/coin_detail_header.dart';
import 'package:gecko/feature/home/presentation/widgets/coin_detail/coin_period_selector.dart';
import 'package:gecko/feature/home/presentation/widgets/coin_detail/coin_price_chart.dart';
import 'package:gecko/feature/home/presentation/widgets/coin_detail/coin_price_overview.dart';
import 'package:gecko/feature/home/presentation/widgets/coin_detail/coin_trade_actions.dart';
import 'package:gecko/feature/home/presentation/widgets/coin_detail/market_statistics_section.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:material_ui/material_ui.dart';

class CoinDetailScreen extends StatefulWidget {
  final HomeMarketWatchCoin coin;

  const CoinDetailScreen({super.key, required this.coin});

  @override
  State<CoinDetailScreen> createState() => _CoinDetailScreenState();
}

class _CoinDetailScreenState extends State<CoinDetailScreen> {
  late final _controller = CoinDetailController(widget.coin);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final coin = _controller.coin;
        final selectedChange = _controller.selectedChange;
        final changeColor = (selectedChange ?? 0) < 0
            ? context.color.onTertiary
            : context.color.tertiary;

        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        BlocBuilder<MarketWatchBloc, MarketWatchState>(
                          builder: (context, state) => CoinDetailHeader(
                            coin: coin,
                            isFavorite: state.favoriteCoinIds.contains(coin.id),
                            onBack: () => _controller.goBack(context),
                            onFavorite: () =>
                                _controller.toggleFavorite(context),
                          ),
                        ),
                        SizedBox(height: 32.h),
                        CoinPriceOverview(
                          coin: coin,
                          selectedChange: selectedChange,
                          priceLabel: _controller.priceLabel,
                          formattedChangeLabel:
                              _controller.formattedChangeLabel,
                          periodDescription: _controller.periodDescription,
                          unavailablePeriodLabel:
                              _controller.unavailablePeriodLabel,
                          changeColor: changeColor,
                        ),
                        SizedBox(height: 36.h),
                        CoinPriceChart(
                          values: _controller.chartValues,
                          labels: _controller.chartLabels,
                          color: changeColor,
                        ),
                        SizedBox(height: 16.h),
                        CoinPeriodSelector(
                          periods: CoinDetailController.periods,
                          selectedIndex: _controller.selectedPeriod,
                          onSelected: _controller.selectPeriod,
                        ),
                        SizedBox(height: 24.h),
                        MarketStatisticsSection(coin: coin),
                      ],
                    ),
                  ),
                ),
                CoinTradeActions(
                  coin: coin,
                  onBuy: () => _controller.showTradeSheet(context, isBuy: true),
                  onSell: () =>
                      _controller.showTradeSheet(context, isBuy: false),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
