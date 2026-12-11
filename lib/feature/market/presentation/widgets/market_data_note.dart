import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class MarketDataNote extends StatelessWidget {
  const MarketDataNote({super.key, required this.currencyCode});

  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    return Text(
      'Illustrative market data · $currencyCode',
      style: context.textStyles.bodySmall?.copyWith(
        color: context.color.onSecondary,
        fontSize: 10.sp,
      ),
    );
  }
}
