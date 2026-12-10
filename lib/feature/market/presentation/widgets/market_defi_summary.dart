import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class MarketDefiSummary extends StatelessWidget {
  const MarketDefiSummary({
    super.key,
    required this.marketCap,
    required this.volume,
    required this.dominance,
    required this.topCoin,
    required this.topCoinDominance,
  });

  final String marketCap;
  final String volume;
  final String dominance;
  final String topCoin;
  final String topCoinDominance;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: context.color.onSecondaryContainer,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DeFi',
            style: context.textStyles.labelMedium?.copyWith(
              color: context.color.secondary,
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Market cap $marketCap  ·  24h volume $volume',
            style: context.textStyles.bodySmall?.copyWith(
              color: context.color.onPrimary,
              fontSize: 11.sp,
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            '$dominance dominance  ·  Top: $topCoin ($topCoinDominance)',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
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
