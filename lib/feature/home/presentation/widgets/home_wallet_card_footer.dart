import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/widgets/credit_card_network_mark.dart';
import 'package:material_ui/material_ui.dart';

class HomeWalletCardFooter extends StatelessWidget {
  const HomeWalletCardFooter({required this.foreground, super.key});

  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'GECKO WALLET',
          style: TextStyle(
            color: foreground,
            fontSize: 8.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.1,
          ),
        ),
        const Spacer(),
        const CreditCardNetworkMark(),
      ],
    );
  }
}
