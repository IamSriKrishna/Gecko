import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:material_ui/material_ui.dart';

class MarketWatchCoinIcon extends StatelessWidget {
  final HomeMarketWatchCoin coin;

  const MarketWatchCoinIcon({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.r,
      width: 40.r,
      decoration: BoxDecoration(color: coin.iconColor, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: coin.imageUrl == null
          ? _buildFallback(context)
          : ClipOval(
              child: Image.network(
                coin.imageUrl!,
                width: 40.r,
                height: 40.r,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildFallback(context),
              ),
            ),
    );
  }

  Widget _buildFallback(BuildContext context) {
    return Text(
      coin.icon,
      style: context.textStyles.titleMedium?.copyWith(
        color: Colors.white,
        fontSize: 22.sp,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
