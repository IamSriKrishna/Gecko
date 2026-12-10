import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/send_crypto_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/primary_action_button.dart';
import 'package:material_ui/material_ui.dart';

class SendCryptoBottomBar extends StatelessWidget {
  const SendCryptoBottomBar({
    required this.amount,
    required this.isSaving,
    required this.onSubmit,
    super.key,
  });

  final double amount;
  final bool isSaving;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Container(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 12.h),
          decoration: BoxDecoration(
            color: context.theme.scaffoldBackgroundColor,
            border: Border(
              top: BorderSide(
                color: context.color.onSecondary.withValues(alpha: 0.12),
              ),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PrimaryActionButton(
                label: isSaving
                    ? 'Sending...'
                    : 'Send ${SendCryptoController.formatCurrency(amount)}',
                icon: const Icon(Icons.arrow_upward_rounded, size: 18),
                onPressed: isSaving ? null : onSubmit,
              ),
              SizedBox(height: 9.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.lock_outline_rounded,
                    size: 12.r,
                    color: context.color.onSecondary,
                  ),
                  SizedBox(width: 5.w),
                  Text(
                    'Demo transfer · no real funds will move',
                    style: context.textStyles.bodySmall?.copyWith(
                      color: context.color.onSecondary,
                      fontSize: 10.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
