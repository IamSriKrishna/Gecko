import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/switch_theme_btn.dart';
import 'package:material_ui/material_ui.dart';

class WalletHeader extends StatelessWidget {
  const WalletHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 16.w, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Wallet',
              style: context.textStyles.headlineSmall?.copyWith(
                color: context.color.onPrimary,
                fontSize: 26.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SwitchThemeBtn(),
        ],
      ),
    );
  }
}
