import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/app_color.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showDepositConfirmationDialog(
  BuildContext context, {
  required String amountLabel,
  required VoidCallback onBackToWallet,
  required VoidCallback onClose,
}) async {
  await showCupertinoModalPopup<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 340.w),
        child: _DepositConfirmationContent(
          amountLabel: amountLabel,
          onBackToWallet: () {
            Navigator.of(dialogContext).pop();
            onBackToWallet();
          },
          onClose: () {
            Navigator.of(dialogContext).pop();
            onClose();
          },
        ),
      ),
    ),
  );
}

class _DepositConfirmationContent extends StatelessWidget {
  const _DepositConfirmationContent({
    required this.amountLabel,
    required this.onBackToWallet,
    required this.onClose,
  });

  final String amountLabel;
  final VoidCallback onBackToWallet;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;
    final foreground = context.color.onPrimary;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(18.w, 18.h, 18.w, 12.h),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0B100E) : Colors.white,
        border: Border.all(
          color: context.color.secondary.withValues(alpha: 0.3),
        ),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48.r,
            height: 48.r,
            decoration: BoxDecoration(
              color: context.color.primary,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_rounded,
              color: AppColor.darkBackground,
              size: 29.r,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            'Deposit simulated',
            textAlign: TextAlign.center,
            style: context.textStyles.titleLarge?.copyWith(
              color: foreground,
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            'Transaction complete. No real funds moved.',
            textAlign: TextAlign.center,
            style: context.textStyles.bodySmall?.copyWith(
              color: context.color.onSecondary,
              fontSize: 11.sp,
            ),
          ),
          SizedBox(height: 16.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF17211D)
                  : context.color.onSecondaryContainer,
              borderRadius: BorderRadius.circular(17.r),
            ),
            child: Column(
              children: [
                _ConfirmationRow(label: 'amount', value: amountLabel),
                SizedBox(height: 10.h),
                const _ConfirmationRow(
                  label: 'Destination',
                  value: 'USD balance',
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          SizedBox(
            width: double.infinity,
            height: 48.h,
            child: CupertinoButton(
              padding: EdgeInsets.zero,
              color: context.color.primary,
              borderRadius: BorderRadius.circular(14.r),
              onPressed: onBackToWallet,
              child: Text(
                'Back to wallet',
                style: context.textStyles.titleSmall?.copyWith(
                  color: AppColor.darkBackground,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          CupertinoButton(
            padding: EdgeInsets.symmetric(vertical: 9.h),
            onPressed: onClose,
            child: Text(
              'Close preview',
              style: context.textStyles.bodySmall?.copyWith(
                color: context.color.onSecondary,
                fontSize: 11.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConfirmationRow extends StatelessWidget {
  const _ConfirmationRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: context.textStyles.bodySmall?.copyWith(
            color: context.color.onSecondary,
            fontSize: 11.sp,
          ),
        ),
        Text(
          value,
          style: context.textStyles.bodySmall?.copyWith(
            color: context.color.onPrimary,
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
