import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/market_watch_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:material_ui/material_ui.dart';

class MarketWatchCoinPrice extends StatelessWidget {
  final HomeMarketWatchCoin coin;
  final Color changeColor;

  const MarketWatchCoinPrice({
    super.key,
    required this.coin,
    required this.changeColor,
  });

  @override
  Widget build(BuildContext context) {
    final price = MarketWatchController.formatPrice(coin);

    return SizedBox(
      width: 78.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            price,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.titleSmall?.copyWith(
              color: context.color.onPrimary,
              fontSize: 13.sp,
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            MarketWatchController.formatPercent(coin.changePercent),
            style: context.textStyles.bodySmall?.copyWith(
              color: changeColor,
              fontSize: 10.sp,
            ),
          ),
        ],
      ),
    );
  }
}
