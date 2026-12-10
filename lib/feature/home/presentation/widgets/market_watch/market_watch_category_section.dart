import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/home_market_watch_coin_row.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:material_ui/material_ui.dart';

class MarketWatchCategorySection extends StatelessWidget {
  const MarketWatchCategorySection({
    required this.category,
    required this.onCoinTap,
    super.key,
  });

  final HomeMarketWatchCategory category;
  final ValueChanged<HomeMarketWatchCoin> onCoinTap;

  @override
  Widget build(BuildContext context) {
    final isEmpty = category.coins.isEmpty;

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        if (index == 0) {
          return Padding(
            padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 8.h),
            child: Text(
              category.title,
              style: context.textStyles.titleMedium?.copyWith(
                color: context.color.onPrimary,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        }

        if (isEmpty) {
          return Padding(
            padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 20.h),
            child: Text(
              category.title == 'Watchlist'
                  ? 'No wishlist added.'
                  : 'No coins to show',
              style: context.textStyles.bodyMedium?.copyWith(
                color: context.color.onSecondary,
                fontSize: 13.sp,
              ),
            ),
          );
        }

        final coin = category.coins[index - 1];
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: HomeMarketWatchCoinRow(
            coin: coin,
            onTap: () => onCoinTap(coin),
          ),
        );
      }, childCount: 1 + (isEmpty ? 1 : category.coins.length)),
    );
  }
}
