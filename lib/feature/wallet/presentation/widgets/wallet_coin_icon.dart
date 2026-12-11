import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:material_ui/material_ui.dart';

class WalletCoinIcon extends StatelessWidget {
  const WalletCoinIcon({
    super.key,
    required this.coin,
    required this.fallbackColor,
  });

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
          ? _fallback(context)
          : ClipOval(
              child: Image.network(
                coin.imageUrl!,
                width: 40.r,
                height: 40.r,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _fallback(context),
              ),
            ),
    );
  }

  Widget _fallback(BuildContext context) {
    return Text(
      coin.symbol.isEmpty ? '?' : coin.symbol.substring(0, 1).toUpperCase(),
      style: context.textStyles.titleMedium?.copyWith(
        color: Colors.white,
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
