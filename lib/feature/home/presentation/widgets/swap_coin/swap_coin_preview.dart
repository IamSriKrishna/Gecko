import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/swap_coin_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:gecko/feature/home/presentation/widgets/demo_transaction_intro.dart';
import 'package:gecko/feature/home/presentation/widgets/swap_coin/swap_coin_form.dart';
import 'package:material_ui/material_ui.dart';

class SwapCoinPreview extends StatelessWidget {
  const SwapCoinPreview({super.key, required this.controller});

  final SwapCoinController controller;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketWatchBloc, MarketWatchState>(
      builder: (context, marketState) =>
          BlocBuilder<DashboardBloc, DashboardState>(
            builder: (context, walletState) {
              controller.configure(marketState.coins, walletState.holdings);

              if (marketState.status == MarketWatchStatus.initial ||
                  marketState.status == MarketWatchStatus.loading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (marketState.status == MarketWatchStatus.failure) {
                return _SwapMessage(
                  message:
                      marketState.errorMessage ??
                      'Market data could not be loaded.',
                  actionLabel: 'Retry',
                  onAction: () => SwapCoinController.retryMarketData(context),
                );
              }
              if (!controller.hasSourceHoldings) {
                return const _SwapMessage(
                  message: 'You need a coin holding with a current market price before you can swap.',
                );
              }
              if (!controller.hasDestinationOptions) {
                return const _SwapMessage(
                  message: 'No other coins with current market prices are available to receive.',
                );
              }

              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 560),
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(21.w, 18.h, 21.w, 24.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const DemoTransactionIntro(
                                heading: 'Make a move for\nyour portfolio.',
                                description: 'Swap a coin you own for another coin at current market prices.',
                              ),
                              SizedBox(height: 26.h),
                              SwapCoinForm(controller: controller),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
    );
  }
}

class _SwapMessage extends StatelessWidget {
  const _SwapMessage({required this.message, this.actionLabel, this.onAction});

  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.textStyles.bodyMedium?.copyWith(
                color: context.color.onSecondary,
              ),
            ),
            if (actionLabel != null && onAction != null) ...[
              SizedBox(height: 16.h),
              TextButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
