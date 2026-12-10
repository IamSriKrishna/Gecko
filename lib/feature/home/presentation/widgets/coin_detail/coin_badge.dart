import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:material_ui/material_ui.dart';

class CoinBadge extends StatelessWidget {
  final HomeMarketWatchCoin coin;

  const CoinBadge({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44.r,
      height: 44.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: coin.iconColor, shape: BoxShape.circle),
      child: coin.imageUrl == null
          ? _buildFallback(context)
          : ClipOval(
              child: Image.network(
                coin.imageUrl!,
                width: 44.r,
                height: 44.r,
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
      style: context.textStyles.titleLarge?.copyWith(
        color: Colors.white,
        fontSize: 26.sp,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
