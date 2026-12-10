import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/wallet_controller.dart';
import 'package:gecko/core/widgets/widget_space.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:gecko/feature/home/presentation/widgets/home_wallet_card.dart';
import 'package:gecko/feature/wallet/presentation/widgets/wallet_actions.dart';
import 'package:gecko/feature/wallet/presentation/widgets/wallet_data_note.dart';
import 'package:gecko/feature/wallet/presentation/widgets/wallet_header.dart';
import 'package:gecko/feature/wallet/presentation/widgets/wallet_holdings_section.dart';
import 'package:material_ui/material_ui.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, dashboardState) =>
          BlocBuilder<MarketWatchBloc, MarketWatchState>(
            builder: (context, marketState) {
              final holdings = WalletController.holdingsFor(
                dashboardState.holdings,
                marketState.coins,
              );
              final totalHoldingsValue = WalletController.totalHoldingsValue(
                quantities: dashboardState.holdings,
                coins: marketState.coins,
              );
              return SafeArea(
                bottom: false,
                child: CustomScrollView(
                  slivers: [
                    const SliverToBoxAdapter(child: WalletHeader()),
                    HomeWalletCard(
                      amount: totalHoldingsValue,
                      showTourTarget: false,
                    ),
                    WidgetSpace(isSliver: true, height: 18.h),
                    const WalletActions(),
                    WidgetSpace(isSliver: true, height: 18.h),

                    SliverToBoxAdapter(
                      child: WalletHoldingsSection(
                        holdings: holdings,
                        isLoading:
                            marketState.status == MarketWatchStatus.initial ||
                            marketState.status == MarketWatchStatus.loading,
                        hasError:
                            marketState.status == MarketWatchStatus.failure,
                        onRetry: () => WalletController.retryAssets(context),
                        onHoldingTap: (holding) =>
                            WalletController.openCoinDetails(
                              context,
                              holding.coin,
                            ),
                      ),
                    ),
                    const SliverToBoxAdapter(child: WalletDataNote()),
                    SliverToBoxAdapter(child: SizedBox(height: 104.h)),
                  ],
                ),
              );
            },
          ),
    );
  }
}
