import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/primary_action_button.dart';
import 'package:material_ui/material_ui.dart';

class SwapCoinBottomBar extends StatelessWidget {
  const SwapCoinBottomBar({
    super.key,
    required this.actionLabel,
    required this.isEnabled,
    required this.isSubmitting,
    required this.onSwap,
  });

  final String actionLabel;
  final bool isEnabled;
  final bool isSubmitting;
  final VoidCallback onSwap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Padding(
          padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 14.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PrimaryActionButton(
                label: isSubmitting ? 'Swapping...' : actionLabel,
                onPressed: isEnabled && !isSubmitting ? onSwap : null,
              ),
              SizedBox(height: 10.h),
              Text(
                'Cash balance is unchanged. Coin quantities update at current prices.',
                textAlign: TextAlign.center,
                style: context.textStyles.bodySmall?.copyWith(
                  color: context.color.onSecondary,
                  fontSize: 10.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
