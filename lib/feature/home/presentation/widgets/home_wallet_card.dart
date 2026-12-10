import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/theme/app_color.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/balance_chart.dart';
import 'package:gecko/core/widgets/widget_space.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/widgets/decorative_circle.dart';
import 'package:hint_kit/hint_kit.dart';
import 'package:gecko/core/controller/home_wallet_card_controller.dart';
import 'package:material_ui/material_ui.dart';

class HomeWalletCard extends StatelessWidget {
  final double amount;
  final String currencyCode;
  final String currencySymbol;
  final bool showTourTarget;

  const HomeWalletCard({
    super.key,
    this.amount = 0.00,
    this.currencyCode = 'USD',
    this.currencySymbol = '\$',
    this.showTourTarget = true,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      buildWhen: (previous, current) =>
          previous.isBalanceHidden != current.isBalanceHidden ||
          previous.balance != current.balance,
      builder: (context, state) {
        final onCard = AppColor.darkonCardColor;
        final isHidden = state.isBalanceHidden;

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
                              context.color.primary,
                              Color.lerp(context.color.primary, onCard, 0.08)!,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(
                            color: onCard.withValues(alpha: 0.08),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: context.color.primary.withValues(
                                alpha: 0.28,
                              ),
                              blurRadius: 28,
                              offset: const Offset(0, 12),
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
                                    _buildHeader(
                                      context,
                                      onCard,
                                      cardWidth,
                                      isHidden,
                                    ),
                                    WidgetSpace(height: 4.h),
                                    _buildAmount(context, onCard, isHidden),
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(top: 8.h),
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
                                            ),
                                          ),
                                        ),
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
          'Your balance starts at \$100 and updates after demo transactions.',
      child: child,
    );
  }

  Widget _buildHeader(
    BuildContext context,
    Color onCard,
    double cardWidth,
    bool isHidden,
  ) {
    final labelStyle = context.textStyles.titleMedium?.copyWith(
      color: onCard,
      fontSize: 14.sp,
    );

    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  'Total Balance',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: labelStyle,
                ),
              ),
              SizedBox(width: 4.w),
              IconButton(
                tooltip: isHidden ? 'Show balance' : 'Hide balance',
                onPressed: () =>
                    HomeWalletCardController.toggleBalanceVisibility(context),
                visualDensity: VisualDensity.compact,
                constraints: BoxConstraints.tightFor(width: 36.r, height: 36.r),
                padding: EdgeInsets.zero,
                color: onCard.withValues(alpha: 0.85),
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    isHidden
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    key: ValueKey(isHidden),
                    size: 18.r,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
          constraints: BoxConstraints(maxWidth: cardWidth * 0.28),
          decoration: BoxDecoration(
            color: onCard.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              currencyCode,
              maxLines: 1,
              style: labelStyle?.copyWith(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAmount(BuildContext context, Color onCard, bool isHidden) {
    final style = context.textStyles.headlineLarge?.copyWith(
      color: onCard,
      fontWeight: FontWeight.bold,
      letterSpacing: -1,
    );

    return Semantics(
      label: isHidden
          ? 'Balance hidden'
          : 'Total balance ${HomeWalletCardController.formatCurrency(amount, currencySymbol)}',
      child: ExcludeSemantics(
        child: SizedBox(
          width: double.infinity,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: isHidden
                ? _fitAmount(
                    Text(
                      '$currencySymbol ••••••',
                      key: const ValueKey('hidden'),
                      maxLines: 1,
                      style: style,
                    ),
                  )
                : TweenAnimationBuilder<double>(
                    key: const ValueKey('visible'),
                    tween: Tween(begin: 0, end: amount),
                    duration: const Duration(milliseconds: 900),
                    curve: Curves.easeOutCubic,
                    builder: (_, value, _) => _fitAmount(
                      Text(
                        HomeWalletCardController.formatCurrency(
                          value,
                          currencySymbol,
                        ),
                        maxLines: 1,
                        style: style,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _fitAmount(Widget amount) {
    return Align(
      alignment: Alignment.centerLeft,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: amount,
      ),
    );
  }
}
