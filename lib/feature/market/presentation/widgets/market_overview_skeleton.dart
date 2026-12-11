import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class MarketOverviewSkeleton extends StatefulWidget {
  const MarketOverviewSkeleton({super.key});

  @override
  State<MarketOverviewSkeleton> createState() => _MarketOverviewSkeletonState();
}

class _MarketOverviewSkeletonState extends State<MarketOverviewSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final background = context.theme.scaffoldBackgroundColor;
    final baseColor = Color.lerp(background, context.color.onSecondary, 0.14)!;
    final highlightColor = Color.lerp(
      background,
      context.color.onSecondary,
      0.28,
    )!;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final progress = _controller.value;
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment(-1.5 + 3 * progress, 0),
            end: Alignment(-0.5 + 3 * progress, 0),
            colors: [baseColor, highlightColor, baseColor],
            stops: const [0.15, 0.5, 0.85],
          ).createShader(bounds),
          child: child,
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: _metricCard(context)),
              SizedBox(width: 12.w),
              Expanded(child: _metricCard(context)),
            ],
          ),
          SizedBox(height: 18.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _block(width: 150.w, height: 13.h),
                      SizedBox(height: 7.h),
                      _block(width: 112.w, height: 10.h),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                _block(width: 32.w, height: 28.h, radius: 8.r),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _block(width: 38.w, height: 10.h),
                SizedBox(height: 8.h),
                _block(width: 245.w, height: 11.h),
                SizedBox(height: 7.h),
                _block(width: 210.w, height: 10.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _metricCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 12.w, 12.h),
      decoration: BoxDecoration(
        color: context.color.onSecondaryContainer,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _block(width: 64.w, height: 11.h),
          SizedBox(height: 8.h),
          _block(width: 100.w, height: 24.h),
          SizedBox(height: 7.h),
          _block(width: 72.w, height: 10.h),
        ],
      ),
    );
  }

  Widget _block({
    required double width,
    required double height,
    double? radius,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius ?? 5.r),
      ),
    );
  }
}
