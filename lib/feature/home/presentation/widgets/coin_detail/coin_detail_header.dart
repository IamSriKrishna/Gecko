import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:material_ui/material_ui.dart';

class CoinDetailHeader extends StatelessWidget {
  final HomeMarketWatchCoin coin;
  final bool isFavorite;
  final VoidCallback onBack;
  final VoidCallback onFavorite;

  const CoinDetailHeader({
    super.key,
    required this.coin,
    required this.isFavorite,
    required this.onBack,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32.h,
      child: Row(
        children: [
          InkWell(
            onTap: onBack,
            borderRadius: BorderRadius.circular(20.r),
            child: SizedBox(
              width: 32.r,
              height: 32.r,
              child: Icon(
                Icons.arrow_back_ios_new,
                size: 16.r,
                color: context.color.onPrimary,
              ),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    coin.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.titleMedium?.copyWith(
                      color: context.color.onPrimary,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: context.color.onSecondaryContainer,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    coin.symbol,
                    style: context.textStyles.bodySmall?.copyWith(
                      color: context.color.onSecondary,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onFavorite,
            borderRadius: BorderRadius.circular(20.r),
            child: SizedBox(
              width: 32.r,
              height: 32.r,
              child: Icon(
                isFavorite ? Icons.star : Icons.star_border,
                size: 21.r,
                color: context.color.onPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
