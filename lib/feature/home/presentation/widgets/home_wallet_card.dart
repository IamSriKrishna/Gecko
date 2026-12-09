import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/app_color.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/balance_chart.dart';
import 'package:gecko/core/widgets/widget_space.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class HomeWalletCard extends StatefulWidget {
  final double amount;
  final String currencyCode;
  final String currencySymbol;

  const HomeWalletCard({
    super.key,
    this.amount = 0.00,
    this.currencyCode = 'USD',
    this.currencySymbol = '\$',
  });

  @override
  State<HomeWalletCard> createState() => _HomeWalletCardState();
}

class _HomeWalletCardState extends State<HomeWalletCard> {
  static const _movements = [
    0.35,
    0.40,
    0.37,
    0.46,
    0.43,
    0.52,
    0.48,
    0.55,
    0.50,
    0.62,
    0.59,
    0.68,
    0.64,
    0.68,
    1.00,
  ];

  bool _hidden = false;

  List<double> get _chartValues {
    if (widget.amount <= 0) return List.filled(24, 0);
    return _movements.map((v) => widget.amount * v).toList();
  }

  String _format(double value) => NumberFormat.currency(
    symbol: widget.currencySymbol,
    decimalDigits: 2,
  ).format(value);

  @override
  Widget build(BuildContext context) {
    final onCard = AppColor.darkonCardColor;

    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 20.h),
        child: Container(
          height: 230.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: context.color.primary,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: context.color.primary.withValues(alpha: 0.35),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.r),
            child: Stack(
              children: [
                Positioned(
                  top: -50.h,
                  right: -40.w,
                  child: _Circle(
                    size: 160.w,
                    color: onCard.withValues(alpha: 0.06),
                  ),
                ),
                Positioned(
                  bottom: -70.h,
                  left: -50.w,
                  child: _Circle(
                    size: 180.w,
                    color: onCard.withValues(alpha: 0.05),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(20.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(context, onCard),
                      WidgetSpace(height: 6.h),
                      _buildAmount(context, onCard),

                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: 8.h),
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 250),
                            opacity: _hidden ? 0.25 : 1,
                            child: BalanceChart(values: _chartValues),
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
    );
  }

  Widget _buildHeader(BuildContext context, Color onCard) {
    final labelStyle = context.textStyles.titleMedium?.copyWith(
      color: onCard,
      fontSize: 14.sp,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text("Total Balance", style: labelStyle),
            WidgetSpace(width: 8.w),
            InkResponse(
              radius: 18.r,
              onTap: () => setState(() => _hidden = !_hidden),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  _hidden
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  key: ValueKey(_hidden),
                  size: 18.r,
                  color: onCard.withValues(alpha: 0.85),
                ),
              ),
            ),
          ],
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: onCard.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Text(
            widget.currencyCode,
            style: labelStyle?.copyWith(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAmount(BuildContext context, Color onCard) {
    final style = context.textStyles.headlineLarge?.copyWith(
      color: onCard,
      fontWeight: FontWeight.bold,
      letterSpacing: -0.5,
    );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: _hidden
          ? Text(
              "${widget.currencySymbol} ••••••",
              key: const ValueKey('hidden'),
              style: style,
            )
          : TweenAnimationBuilder<double>(
              key: const ValueKey('visible'),
              tween: Tween(begin: 0, end: widget.amount),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (_, value, __) => Text(_format(value), style: style),
            ),
    );
  }
}

class _Circle extends StatelessWidget {
  final double size;
  final Color color;

  const _Circle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}
