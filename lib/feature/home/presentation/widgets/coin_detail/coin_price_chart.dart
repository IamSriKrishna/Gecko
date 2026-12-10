import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/widgets/coin_detail/price_chart_painter.dart';
import 'package:material_ui/material_ui.dart';

class CoinPriceChart extends StatelessWidget {
  final List<double> values;
  final List<String> labels;
  final Color color;

  const CoinPriceChart({
    super.key,
    required this.values,
    required this.labels,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 194.h,
          width: double.infinity,
          child: values.length < 2
              ? Center(
                  child: Text(
                    'Chart data for this period is unavailable.',
                    style: context.textStyles.bodySmall?.copyWith(
                      color: context.color.onSecondary,
                      fontSize: 12.sp,
                    ),
                  ),
                )
              : CustomPaint(
                  painter: PriceChartPainter(
                    values: values,
                    color: color,
                    gridColor: context.color.tertiaryContainer,
                  ),
                ),
        ),
        SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: labels
              .map(
                (label) => Text(
                  label,
                  style: context.textStyles.bodySmall?.copyWith(
                    color: context.color.onSecondary,
                    fontSize: 10.sp,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
