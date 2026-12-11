import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardCreditCardMarketChange extends StatelessWidget {
  const OnBoardCreditCardMarketChange({
    required this.change,
    required this.coin,
    required this.accent,
    required this.mutedForeground,
    super.key,
  });

  final double? change;
  final MarketCoin? coin;
  final Color accent;
  final Color mutedForeground;

  @override
  Widget build(BuildContext context) {
    final percentageChange = change;
    return SizedBox(
      height: 20.h,
      child: AnimatedOpacity(
        opacity: coin == null ? 0 : 1,
        duration: const Duration(milliseconds: 350),
        child: Row(
          children: [
            Icon(
              percentageChange != null && percentageChange < 0
                  ? Icons.south_east
                  : Icons.north_east,
              size: 12.sp,
              color: accent,
            ),
            SizedBox(width: 4.w),
            Text(
              percentageChange == null
                  ? '—'
                  : '${percentageChange >= 0 ? '+' : ''}${percentageChange.toStringAsFixed(2)}%',
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                color: accent,
              ),
            ),
            SizedBox(width: 7.w),
            Text(
              coin?.symbol.toUpperCase() ?? 'PORTFOLIO',
              style: TextStyle(
                fontSize: 9.sp,
                color: mutedForeground,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
