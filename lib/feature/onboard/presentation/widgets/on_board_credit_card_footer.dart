import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:gecko/core/widgets/credit_card_network_mark.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardCreditCardFooter extends StatelessWidget {
  const OnBoardCreditCardFooter({
    required this.coin,
    required this.mutedForeground,
    super.key,
  });

  final MarketCoin? coin;
  final Color mutedForeground;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            coin?.name.toUpperCase() ?? 'DIGITAL MARKET CARD',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: mutedForeground,
              fontSize: 8.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.1,
            ),
          ),
        ),
        SizedBox(width: 6.w),
        const CreditCardNetworkMark(),
      ],
    );
  }
}
