import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/fonts/app_text.dart';
import 'package:gecko/core/theme/app_color.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/balance_chart.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_event.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/common/app_image_key.dart';
import 'package:intl/intl.dart';

class OnBoardCard extends StatelessWidget {
  const OnBoardCard({super.key});

  static const _initialDisplayPrice = 47656.0;
  static final _initialChartValues = List<double>.filled(
    24,
    _initialDisplayPrice,
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketWatchBloc, MarketWatchState>(
      builder: (context, state) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth * 0.92;
            final height = (MediaQuery.sizeOf(context).height * 0.49).clamp(
              290.0,
              400.0,
            );
            final coin = state.coins.isEmpty ? null : state.coins.first;
            final cardBase = context.color.primary;
            final cardSurface = Color.lerp(
              cardBase,
              context.color.primaryContainer,
              0.38,
            )!;
            return SizedBox(
              height: height,
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    AppImageKey.vericalOval,
                    color: context.color.tertiaryContainer,
                    width: width * 0.85,
                    fit: BoxFit.contain,
                  ),
                  Image.asset(
                    AppImageKey.horizontalOval,
                    width: width * 2,
                    color: context.color.tertiaryContainer,
                    fit: BoxFit.contain,
                  ),
                  Center(
                    child: Transform.rotate(
                      angle: 0.085,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(26.r),
                        child: Container(
                          width: width,
                          height: width * 0.66,
                          padding: EdgeInsets.all(18.r),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color.lerp(
                                  cardSurface,
                                  context.color.onPrimary,
                                  0.1,
                                )!,
                                cardBase,
                                Color.lerp(
                                  cardBase,
                                  context.color.shadow,
                                  0.22,
                                )!,
                              ],
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: context.color.shadow.withValues(
                                  alpha: 0.3,
                                ),
                                blurRadius: 28.r,
                                offset: Offset(0, 16.h),
                              ),
                            ],
                          ),
                          child: _buildMarketContent(context, state, coin),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildMarketContent(
    BuildContext context,
    MarketWatchState state,
    MarketCoin? coin,
  ) {
    final loadedCoin =
        state.status == MarketWatchStatus.success && coin?.currentPrice != null
        ? coin
        : null;
    final livePrice = loadedCoin?.currentPrice ?? _initialDisplayPrice;
    final change = loadedCoin?.priceChangePercentage24h;
    final primaryText = AppColor.darkBackground;
    final mutedText = AppColor.darkBackground.withValues(alpha: 0.72);
    final positive = AppColor.darkBackground;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28.r,
              height: 28.r,
              decoration: BoxDecoration(
                color: primaryText.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: primaryText.withValues(alpha: 0.2)),
              ),
              child: Icon(
                Icons.account_balance_wallet_outlined,
                size: 16.r,
                color: primaryText,
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              AppText.appName.toUpperCase(),
              style: TextStyle(
                color: primaryText,
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
              ),
            ),
            const Spacer(),
            Icon(Icons.contactless, size: 21.r, color: primaryText),
            SizedBox(width: 10.w),
            _buildChip(),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          'MARKET BALANCE',
          style: TextStyle(
            color: mutedText,
            fontSize: 9.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.4,
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: _initialDisplayPrice, end: livePrice),
                duration: const Duration(milliseconds: 2800),
                curve: Curves.easeInOutSine,
                builder: (context, value, child) {
                  return Text(
                    NumberFormat('#,##0.00').format(value),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 31.sp,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.8,
                      color: primaryText,
                    ),
                  );
                },
              ),
            ),
            SizedBox(width: 8.w),
            SizedBox(
              width: 34.w,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                child: Text(
                  loadedCoin?.quoteCurrency ?? 'USD',
                  key: ValueKey(loadedCoin?.quoteCurrency ?? 'USD'),
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                    color: mutedText,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 2.h),
        SizedBox(
          height: 22.h,
          child: AnimatedOpacity(
            opacity: loadedCoin == null ? 0 : 1,
            duration: const Duration(milliseconds: 350),
            child: Row(
              children: [
                Icon(
                  change != null && change < 0
                      ? Icons.south_east
                      : Icons.north_east,
                  size: 12.sp,
                  color: positive,
                ),
                SizedBox(width: 4.w),
                Text(
                  change == null
                      ? '—'
                      : '${change >= 0 ? '+' : ''}${change.toStringAsFixed(2)}%',
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                    color: positive,
                  ),
                ),
                SizedBox(width: 7.w),
                Text(
                  loadedCoin?.symbol.toUpperCase() ?? 'PORTFOLIO',
                  style: TextStyle(
                    fontSize: 9.sp,
                    color: mutedText,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (state.status == MarketWatchStatus.failure)
          SizedBox(
            height: 24.h,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    state.errorMessage ?? 'Unable to load market data.',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.bodySmall?.copyWith(
                      color: primaryText,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context.read<MarketWatchBloc>().add(
                    const LoadMarketWatchCoins(),
                  ),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        SizedBox(height: 2.h),
        Expanded(
          child: BalanceChart(
            values: loadedCoin?.sparklinePrices ?? _initialChartValues,
            duration: const Duration(milliseconds: 1400),
            lineColor: positive,
          ),
        ),
        SizedBox(height: 2.h),
        Row(
          children: [
            Expanded(
              child: Text(
                loadedCoin?.name.toUpperCase() ?? 'DIGITAL MARKET CARD',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: mutedText,
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.1,
                ),
              ),
            ),
            SizedBox(width: 6.w),
            _buildNetworkMark(),
          ],
        ),
      ],
    );
  }

  Widget _buildChip() {
    return Container(
      width: 34.w,
      height: 25.h,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF6DFA2), Color(0xFFC9A85F), Color(0xFFE7CE8E)],
        ),
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(
          color: const Color(0xFFFFF1C9).withValues(alpha: 0.7),
        ),
      ),
      child: CustomPaint(painter: _CardChipPainter()),
    );
  }

  Widget _buildNetworkMark() {
    return SizedBox(
      width: 31.w,
      height: 18.h,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            child: Container(
              width: 17.r,
              height: 17.r,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFEF6A62),
              ),
            ),
          ),
          Positioned(
            left: 11.r,
            child: Container(
              width: 17.r,
              height: 17.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFFC45B).withValues(alpha: 0.9),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CardChipPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF8A703D).withValues(alpha: 0.8)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.31, 0, size.width * 0.38, size.height),
        const Radius.circular(3),
      ),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.31, size.height * 0.5),
      Offset(size.width * 0.69, size.height * 0.5),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.5, 0),
      Offset(size.width * 0.5, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.34),
      Offset(size.width * 0.31, size.height * 0.34),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.69, size.height * 0.66),
      Offset(size.width, size.height * 0.66),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _CardChipPainter oldDelegate) => false;
}
