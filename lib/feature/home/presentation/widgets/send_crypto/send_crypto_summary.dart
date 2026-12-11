import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/send_crypto_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/widgets/transaction_summary_card.dart';
import 'package:gecko/feature/home/presentation/widgets/transaction_summary_row.dart';
import 'package:material_ui/material_ui.dart';

class SendCryptoSummary extends StatelessWidget {
  const SendCryptoSummary({
    required this.amount,
    required this.balanceAfter,
    super.key,
  });

  final double amount;
  final double balanceAfter;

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
              'Transfer summary',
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
          label: 'Sending',
          value: SendCryptoController.formatUsdc(amount),
        ),
        SizedBox(height: 11.h),
        const TransactionSummaryRow(label: 'Network fee', value: '\$0.00'),
        SizedBox(height: 11.h),
        TransactionSummaryRow(
          label: 'Balance after transaction',
          value: SendCryptoController.formatCurrency(balanceAfter),
        ),
      ],
    );
  }
}
