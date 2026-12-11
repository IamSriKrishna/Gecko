import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/balance_chart.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:gecko/feature/onboard/presentation/widgets/on_board_credit_card_failure.dart';
import 'package:gecko/feature/onboard/presentation/widgets/on_board_credit_card_footer.dart';
import 'package:gecko/feature/onboard/presentation/widgets/on_board_credit_card_header.dart';
import 'package:gecko/feature/onboard/presentation/widgets/on_board_credit_card_market_change.dart';
import 'package:gecko/feature/onboard/presentation/widgets/on_board_credit_card_price.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardCreditCard extends StatelessWidget {
  const OnBoardCreditCard({
    required this.state,
    required this.coin,
    required this.initialDisplayPrice,
    required this.initialChartValues,
    super.key,
  });

  final MarketWatchState state;
  final MarketCoin? coin;
  final double initialDisplayPrice;
  final List<double> initialChartValues;

  @override
  Widget build(BuildContext context) {
    final loadedCoin =
        state.status == MarketWatchStatus.success && coin?.currentPrice != null
        ? coin
        : null;
    final livePrice = loadedCoin?.currentPrice ?? initialDisplayPrice;
    final change = loadedCoin?.priceChangePercentage24h;
    final cardBase = context.color.primary;
    final cardSurface = Color.lerp(
      cardBase,
      context.color.primaryContainer,
      0.38,
    )!;
    final foreground = context.color.onPrimary;
    final mutedForeground = foreground.withValues(alpha: 0.72);
    final marketAccent = context.color.tertiary;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26.r),
        boxShadow: [
          BoxShadow(
            color: context.color.shadow.withValues(alpha: 0.3),
            blurRadius: 28.r,
            offset: Offset(0, 16.h),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26.r),
        child: Container(
          padding: EdgeInsets.all(18.r),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(cardSurface, foreground, 0.1)!,
                cardBase,
                Color.lerp(cardBase, context.color.shadow, 0.22)!,
              ],
            ),
            border: Border.all(
              color: foreground.withValues(alpha: 0.28),
              width: 1.2,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OnBoardCreditCardHeader(foreground: foreground),
              SizedBox(height: 5.h),
              Text(
                'MARKET BALANCE',
                style: TextStyle(
                  color: mutedForeground,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                ),
              ),
              SizedBox(height: 2.h),
              OnBoardCreditCardPrice(
                initialPrice: initialDisplayPrice,
                livePrice: livePrice,
                currency: loadedCoin?.quoteCurrency ?? 'USD',
                foreground: foreground,
              ),
              SizedBox(height: 2.h),
              OnBoardCreditCardMarketChange(
                change: change,
                coin: loadedCoin,
                accent: marketAccent,
                mutedForeground: mutedForeground,
              ),
              SizedBox(height: 3.h),
              Expanded(
                child: state.status == MarketWatchStatus.failure
                    ? OnBoardCreditCardFailure(
                        state: state,
                        foreground: foreground,
                      )
                    : BalanceChart(
                        values:
                            loadedCoin?.sparklinePrices ?? initialChartValues,
                        duration: const Duration(milliseconds: 1400),
                        lineColor: marketAccent,
                      ),
              ),
              SizedBox(height: 3.h),
              OnBoardCreditCardFooter(
                coin: loadedCoin,
                mutedForeground: mutedForeground,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
