import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/market_watch_skeleton_block.dart';
import 'package:material_ui/material_ui.dart';

class MarketWatchSkeleton extends StatefulWidget {
  const MarketWatchSkeleton({super.key});

  @override
  State<MarketWatchSkeleton> createState() => _MarketWatchSkeletonState();
}

class _MarketWatchSkeletonState extends State<MarketWatchSkeleton>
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

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: AnimatedBuilder(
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
          children: [
            for (var index = 0; index < 4; index++)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                child: Row(
                  children: [
                    MarketWatchSkeletonBlock(
                      width: 40.r,
                      height: 40.r,
                      radius: 20.r,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MarketWatchSkeletonBlock(
                            width: 92.w,
                            height: 12.h,
                            radius: 6.r,
                          ),
                          SizedBox(height: 7.h),
                          MarketWatchSkeletonBlock(
                            width: 42.w,
                            height: 9.h,
                            radius: 5.r,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 52.w, height: 24.h),
                    SizedBox(width: 10.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        MarketWatchSkeletonBlock(
                          width: 70.w,
                          height: 12.h,
                          radius: 6.r,
                        ),
                        SizedBox(height: 7.h),
                        MarketWatchSkeletonBlock(
                          width: 42.w,
                          height: 9.h,
                          radius: 5.r,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
