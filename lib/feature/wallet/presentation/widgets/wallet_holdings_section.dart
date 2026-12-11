import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/wallet/data/models/wallet_holding_view.dart';
import 'package:gecko/feature/wallet/presentation/widgets/wallet_holding_row.dart';
import 'package:material_ui/material_ui.dart';

class WalletHoldingsSection extends StatelessWidget {
  const WalletHoldingsSection({
    super.key,
    required this.holdings,
    required this.isLoading,
    required this.hasError,
    required this.onRetry,
    required this.onHoldingTap,
    required this.currencyCode,
    required this.inrPerUsd,
  });

  final List<WalletHoldingView> holdings;
  final bool isLoading;
  final bool hasError;
  final VoidCallback onRetry;
  final ValueChanged<WalletHoldingView> onHoldingTap;
  final String currencyCode;
  final double? inrPerUsd;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your holdings',
            style: context.textStyles.titleLarge?.copyWith(
              color: context.color.onPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8.h),
          if (isLoading)
            const _HoldingsMessage('Loading your holdings…')
          else if (hasError)
            _RetryMessage(onRetry: onRetry)
          else if (holdings.isEmpty)
            const _HoldingsMessage('Your purchased assets will appear here.')
          else
            for (final holding in holdings)
              WalletHoldingRow(
                holding: holding,
                onTap: () => onHoldingTap(holding),
                currencyCode: currencyCode,
                inrPerUsd: inrPerUsd,
              ),
        ],
      ),
    );
  }
}

class _HoldingsMessage extends StatelessWidget {
  const _HoldingsMessage(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 22.h),
      child: Text(
        message,
        style: context.textStyles.bodySmall?.copyWith(
          color: context.color.onSecondary,
          fontSize: 12.sp,
        ),
      ),
    );
  }
}

class _RetryMessage extends StatelessWidget {
  const _RetryMessage({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Market prices are unavailable.',
              style: context.textStyles.bodySmall?.copyWith(
                color: context.color.onSecondary,
                fontSize: 12.sp,
              ),
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
