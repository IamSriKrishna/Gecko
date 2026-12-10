import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/swap_coin_controller.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/widgets/demo_transaction_intro.dart';
import 'package:gecko/feature/home/presentation/widgets/swap_coin/swap_coin_amount_card.dart';
import 'package:gecko/feature/home/presentation/widgets/swap_coin/swap_coin_quote.dart';
import 'package:material_ui/material_ui.dart';

class SwapCoinPreview extends StatelessWidget {
  const SwapCoinPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      buildWhen: (previous, current) => previous.balance != current.balance,
      builder: (context, state) => CustomScrollView(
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
                        heading: 'A fresh move for\nyour portfolio.',
                        description: 'Preview a USDC-to-Bitcoin exchange.',
                      ),
                      SizedBox(height: 26.h),
                      SwapCoinAmountCard(
                        label: 'You pay',
                        amount: '100.00',
                        symbol: 'USDC',
                        detail:
                            'Available · ${SwapCoinController.formatUsdcBalance(state.balance)}',
                      ),
                      SizedBox(height: 12.h),
                      const SwapCoinAmountCard(
                        label: 'You receive · estimated',
                        amount: '0.00148',
                        symbol: 'BTC',
                        detail: '1 BTC ≈ \$67,432.80',
                      ),
                      SizedBox(height: 12.h),
                      const SwapCoinQuote(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
