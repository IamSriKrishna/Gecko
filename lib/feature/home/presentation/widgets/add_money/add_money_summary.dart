import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/add_money_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/widgets/transaction_summary_card.dart';
import 'package:gecko/feature/home/presentation/widgets/transaction_summary_row.dart';
import 'package:material_ui/material_ui.dart';

class AddMoneySummary extends StatelessWidget {
  const AddMoneySummary({required this.amount, super.key});

  final double amount;

  @override
  Widget build(BuildContext context) {
    return TransactionSummaryCard(
      children: [
        Row(
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 17.r,
              color: context.color.secondary,
            ),
            SizedBox(width: 8.w),
            Text(
              'Deposit summary',
              style: context.textStyles.titleSmall?.copyWith(
                color: context.color.onPrimary,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        TransactionSummaryRow(
          label: 'Amount',
          value: AddMoneyController.formatCurrency(amount),
        ),
        SizedBox(height: 11.h),
        const TransactionSummaryRow(label: 'Fee', value: '\$0.00'),
        SizedBox(height: 14.h),
        Divider(
          height: 1,
          color: context.color.onSecondary.withValues(alpha: 0.16),
        ),
        SizedBox(height: 14.h),
        Row(
          children: [
            Expanded(
              child: Text(
                'Total to add',
                style: context.textStyles.titleSmall?.copyWith(
                  color: context.color.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              AddMoneyController.formatCurrency(amount),
              style: context.textStyles.titleMedium?.copyWith(
                color: context.color.onPrimary,
                fontSize: 17.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
