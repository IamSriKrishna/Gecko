import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class WalletDataNote extends StatelessWidget {
  const WalletDataNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 0),
      child: Text(
        'Demo portfolio · balances update after trades.',
        style: context.textStyles.bodySmall?.copyWith(
          color: context.color.onSecondary,
          fontSize: 10.sp,
        ),
      ),
    );
  }
}
