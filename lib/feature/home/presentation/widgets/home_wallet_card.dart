import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/bloc/display_currency_bloc.dart';
import 'package:gecko/core/bloc/display_currency_event.dart';
import 'package:gecko/core/theme/app_color.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/controller/market_controller.dart';
import 'package:gecko/core/widgets/balance_chart.dart';
import 'package:gecko/core/widgets/widget_space.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_bloc.dart';
import 'package:gecko/feature/home/presentation/widgets/home_wallet_card_amount.dart';
import 'package:gecko/feature/home/presentation/widgets/home_wallet_card_footer.dart';
import 'package:gecko/feature/home/presentation/widgets/home_wallet_card_header.dart';
import 'package:gecko/feature/home/presentation/widgets/decorative_circle.dart';
import 'package:hint_kit/hint_kit.dart';
import 'package:gecko/core/controller/home_wallet_card_controller.dart';
import 'package:material_ui/material_ui.dart';

class HomeWalletCard extends StatelessWidget {
  final double amount;
  final String sourceCurrency;
  final bool showTourTarget;

  const HomeWalletCard({
    super.key,
    this.amount = 0.00,
    this.sourceCurrency = 'USD',
    this.showTourTarget = true,
  });

  @override
  Widget build(BuildContext context) {
    final currencyCode = context
        .watch<DisplayCurrencyBloc>()
        .state
        .currencyCode;
    final exchangeRate = context
        .watch<MarketOverviewBloc>()
        .state
        .overview
        ?.inrPerUsd;
    final currencySymbol = MarketController.currencySymbol(currencyCode);
    final displayAmount = MarketController.convertCurrency(
      amount,
      sourceCurrency: sourceCurrency,
      targetCurrency: currencyCode,
      inrPerUsd: exchangeRate,
    );

    return BlocBuilder<DashboardBloc, DashboardState>(
      buildWhen: (previous, current) =>
          previous.isBalanceHidden != current.isBalanceHidden ||
          previous.balance != current.balance,
      builder: (context, state) {
        final onCard = AppColor.darkBackground;
        final isHidden = state.isBalanceHidden;
        final cardSurface = Color.lerp(
          context.color.primary,
          context.color.primaryContainer,
          0.38,
        )!;

        return SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 20.h),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final cardWidth = math.min(constraints.maxWidth, 680.0);
                final cardHeight = (cardWidth * 0.55).clamp(205.0, 260.0);

                return Center(
                  child: _withTourTarget(
                    SizedBox(
                      width: cardWidth,
                      height: cardHeight,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color.lerp(cardSurface, onCard, 0.1)!,
                              context.color.primary,
                              Color.lerp(
                                context.color.primary,
                                context.color.shadow,
                                0.22,
                              )!,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(
                            color: onCard.withValues(alpha: 0.28),
                            width: 1.2,
                          ),
                          boxShadow: context.theme.brightness == Brightness.dark
                              ? null
                              : [
                                  BoxShadow(
                                    color: context.color.shadow.withValues(
                                      alpha: 0.3,
                                    ),
                                    blurRadius: 28.r,
                                    offset: Offset(0, 16.h),
                                  ),
                                ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24.r),
                          child: Stack(
                            children: [
                              Positioned(
                                top: -50.h,
                                right: -40.w,
                                child: DecorativeCircle(
                                  size: 160.w,
                                  color: onCard.withValues(alpha: 0.06),
                                ),
                              ),
                              Positioned(
                                bottom: -70.h,
                                left: -50.w,
                                child: DecorativeCircle(
                                  size: 180.w,
                                  color: onCard.withValues(alpha: 0.05),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.all(
                                  cardWidth < 340 ? 16.r : 20.r,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    HomeWalletCardHeader(
                                      currencyCode: currencyCode,
                                      isHidden: isHidden,
                                      foreground: onCard,
                                      onCurrencyChanged: (code) {
                                        if (code != null) {
                                          context
                                              .read<DisplayCurrencyBloc>()
                                              .add(SetDisplayCurrency(code));
                                        }
                                      },
                                    ),
                                    WidgetSpace(height: 7.h),
                                    HomeWalletCardAmount(
                                      amount: displayAmount,
                                      currencySymbol: currencySymbol,
                                      isHidden: isHidden,
                                      foreground: onCard,
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(top: 5.h),
                                        child: ExcludeSemantics(
                                          child: AnimatedOpacity(
                                            duration: const Duration(
                                              milliseconds: 250,
                                            ),
                                            opacity: isHidden ? 0 : 1,
                                            child: BalanceChart(
                                              values:
                                                  HomeWalletCardController.chartValues(
                                                    amount,
                                                  ),
                                              lineColor: context.color.tertiary,
                                              duration: const Duration(
                                                milliseconds: 900,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    HomeWalletCardFooter(
                                      foreground: onCard.withValues(
                                        alpha: 0.72,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _withTourTarget(Widget child) {
    if (!showTourTarget) return child;
    return HintTarget(
      tour: 'onboarding',
      order: 3,
      title: 'Your wallet balance',
      description:
          'Your balance starts at \$100 and updates after transactions.',
      child: child,
    );
  }
}
