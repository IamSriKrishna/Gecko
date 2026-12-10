import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:material_ui/material_ui.dart';

class MarketWatchCoinName extends StatelessWidget {
  final HomeMarketWatchCoin coin;

  const MarketWatchCoinName({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            coin.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.titleSmall?.copyWith(
              color: context.color.onPrimary,
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            coin.symbol,
            style: context.textStyles.bodySmall?.copyWith(
              color: context.color.onSecondary,
              fontSize: 10.sp,
            ),
          ),
        ],
      ),
    );
  }
}
