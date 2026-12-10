import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/market_watch_coin_icon.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/market_watch_coin_name.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/market_watch_coin_price.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/market_watch_trend_painter.dart';
import 'package:material_ui/material_ui.dart';

class HomeMarketWatchCoinRow extends StatelessWidget {
  final HomeMarketWatchCoin coin;
  final VoidCallback? onTap;

  const HomeMarketWatchCoinRow({super.key, required this.coin, this.onTap});

  @override
  Widget build(BuildContext context) {
    final changeColor = (coin.changePercent ?? 0) < 0
        ? context.color.onTertiary
        : context.color.tertiary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: SizedBox(
        height: 62.h,
        child: Row(
          children: [
            MarketWatchCoinIcon(coin: coin),
            SizedBox(width: 12.w),
            MarketWatchCoinName(coin: coin),
            SizedBox(
              width: 52.w,
              height: 28.h,
              child: CustomPaint(
                painter: MarketWatchTrendPainter(
                  values: coin.trend,
                  color: changeColor,
                ),
              ),
            ),
            SizedBox(width: 10.w),
            MarketWatchCoinPrice(coin: coin, changeColor: changeColor),
          ],
        ),
      ),
    );
  }
}
