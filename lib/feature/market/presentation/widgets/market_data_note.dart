import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class MarketDataNote extends StatelessWidget {
  const MarketDataNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Illustrative market data · USD',
      style: context.textStyles.bodySmall?.copyWith(
        color: context.color.onSecondary,
        fontSize: 10.sp,
      ),
    );
  }
}
