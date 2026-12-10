import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/add_money_controller.dart';
import 'package:gecko/core/theme/app_color.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:material_ui/material_ui.dart';

class AddMoneyAmountCard extends StatelessWidget {
  const AddMoneyAmountCard({
    required this.controller,
    required this.amount,
    required this.quickAmounts,
    required this.onChanged,
    required this.validateAmount,
    required this.onQuickAmountSelected,
    super.key,
  });

  final TextEditingController controller;
  final double amount;
  final List<int> quickAmounts;
  final VoidCallback onChanged;
  final FormFieldValidator<String> validateAmount;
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
            'How much would you like to add?',
            style: context.textStyles.titleSmall?.copyWith(
              color: context.color.onPrimary,
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 7.h),
          BlocBuilder<DashboardBloc, DashboardState>(
            buildWhen: (previous, current) =>
                previous.balance != current.balance,
            builder: (context, state) => Text(
              'Current balance  ${AddMoneyController.formatCurrency(state.balance)}',
              style: context.textStyles.bodySmall?.copyWith(
                color: context.color.onSecondary,
                fontSize: 11.sp,
              ),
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
                  validator: validateAmount,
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
          SizedBox(height: 12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              for (final quickAmount in quickAmounts)
                _QuickAmountChip(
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

class _QuickAmountChip extends StatelessWidget {
  const _QuickAmountChip({
    required this.amount,
    required this.isSelected,
    required this.onTap,
  });

  final int amount;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = isSelected
        ? AppColor.darkBackground
        : context.color.onPrimary;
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
          '+\$$amount',
          style: context.textStyles.labelMedium?.copyWith(
            color: foreground,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
