import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/market_watch_trend_painter.dart';
import 'package:material_ui/material_ui.dart';

class MarketAssetRow extends StatelessWidget {
  const MarketAssetRow({
    super.key,
    required this.coin,
    required this.priceLabel,
    required this.changeLabel,
    required this.changeColor,
    required this.iconColor,
    required this.onTap,
  });

  final MarketCoin coin;
  final String priceLabel;
  final String changeLabel;
  final Color changeColor;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: SizedBox(
        height: 66.h,
        child: Row(
          children: [
            _CoinIcon(coin: coin, fallbackColor: iconColor),
            SizedBox(width: 12.w),
            Expanded(
              flex: 5,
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
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    coin.symbol.toUpperCase(),
                    style: context.textStyles.bodySmall?.copyWith(
                      color: context.color.onSecondary,
                      fontSize: 10.sp,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: SizedBox(
                height: 28.h,
                child: CustomPaint(
                  painter: MarketWatchTrendPainter(
                    values: coin.sparklinePrices,
                    color: changeColor,
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              flex: 4,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    priceLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.titleSmall?.copyWith(
                      color: context.color.onPrimary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    changeLabel,
                    style: context.textStyles.bodySmall?.copyWith(
                      color: changeColor,
                      fontSize: 10.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CoinIcon extends StatelessWidget {
  const _CoinIcon({required this.coin, required this.fallbackColor});

  final MarketCoin coin;
  final Color fallbackColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40.r,
      height: 40.r,
      decoration: BoxDecoration(color: fallbackColor, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: coin.imageUrl == null
          ? Text(
              coin.symbol.isEmpty
                  ? '?'
                  : coin.symbol.substring(0, 1).toUpperCase(),
              style: context.textStyles.titleMedium?.copyWith(
                color: Colors.white,
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            )
          : ClipOval(
              child: Image.network(
                coin.imageUrl!,
                width: 40.r,
                height: 40.r,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Text(
                  coin.symbol.isEmpty
                      ? '?'
                      : coin.symbol.substring(0, 1).toUpperCase(),
                  style: context.textStyles.titleMedium?.copyWith(
                    color: Colors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
    );
  }
}
