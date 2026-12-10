import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/send_crypto_controller.dart';
import 'package:gecko/core/theme/app_color.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class SendCryptoAmountCard extends StatelessWidget {
  const SendCryptoAmountCard({
    required this.controller,
    required this.amount,
    required this.balance,
    required this.quickAmounts,
    required this.onChanged,
    required this.validateAmount,
    required this.onQuickAmountSelected,
    super.key,
  });

  final TextEditingController controller;
  final double amount;
  final double balance;
  final List<int> quickAmounts;
  final VoidCallback onChanged;
  final FormFieldValidator<String> Function(double balance) validateAmount;
  final ValueChanged<int> onQuickAmountSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(18.w, 18.h, 18.w, 16.h),
      decoration: BoxDecoration(
        color: context.color.onSecondaryContainer,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: context.color.onSecondary.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How much would you like to send?',
            style: context.textStyles.titleSmall?.copyWith(
              color: context.color.onPrimary,
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 7.h),
          Text(
            'Available  ${SendCryptoController.formatCurrency(balance)}',
            style: context.textStyles.bodySmall?.copyWith(
              color: context.color.onSecondary,
              fontSize: 11.sp,
            ),
          ),
          SizedBox(height: 18.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '\$',
                style: context.textStyles.headlineMedium?.copyWith(
                  color: context.color.secondary,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 7.w),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d*\.?\d{0,2}'),
                    ),
                  ],
                  style: context.textStyles.headlineLarge?.copyWith(
                    color: context.color.onPrimary,
                    fontSize: 38.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -1.5,
                  ),
                  onChanged: (_) => onChanged(),
                  validator: validateAmount(balance),
                  decoration: InputDecoration(
                    hintText: '0.00',
                    hintStyle: context.textStyles.headlineLarge?.copyWith(
                      color: context.color.onSecondary.withValues(alpha: 0.45),
                      fontSize: 38.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    errorStyle: TextStyle(fontSize: 11.sp),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          Text(
            'USDC · approx. ${SendCryptoController.formatCurrency(amount)}',
            style: context.textStyles.bodySmall?.copyWith(
              color: context.color.onSecondary,
              fontSize: 11.sp,
            ),
          ),
          SizedBox(height: 14.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              for (final quickAmount in quickAmounts)
                _SendAmountChip(
                  amount: quickAmount,
                  isSelected: amount == quickAmount,
                  onTap: () => onQuickAmountSelected(quickAmount),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SendAmountChip extends StatelessWidget {
  const _SendAmountChip({
    required this.amount,
    required this.isSelected,
    required this.onTap,
  });

  final int amount;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 9.h),
        decoration: BoxDecoration(
          color: isSelected
              ? context.color.primary
              : context.theme.scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected
                ? context.color.primary
                : context.color.onSecondary.withValues(alpha: 0.12),
          ),
        ),
        child: Text(
          '\$$amount',
          style: context.textStyles.labelMedium?.copyWith(
            color: isSelected
                ? AppColor.darkBackground
                : context.color.onPrimary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
