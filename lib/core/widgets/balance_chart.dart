
import 'dart:math' as math;
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

class BalanceChart extends StatelessWidget {
  final List<double> values;

  const BalanceChart({
    super.key,
    required this.values,
  });

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) {
      return const SizedBox.shrink();
    }

    final minValue = values.reduce(math.min);
    final maxValue = values.reduce(math.max);

    final padding = math.max((maxValue - minValue) * 0.2, 1.0);

    final spots = values.asMap().entries.map((entry) {
      return FlSpot(
        entry.key.toDouble(),
        entry.value,
      );
    }).toList();

    return LineChart(
      LineChartData(
        minX: 0,
        maxX: math.max(values.length - 1, 1).toDouble(),
        minY: minValue - padding,
        maxY: maxValue + padding,

        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),

        lineTouchData: const LineTouchData(
          enabled: false,
        ),

        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: const Color(0xFF35552A),
            barWidth: 2,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(show: false),
          ),
        ],
      ),
      duration: const Duration(milliseconds: 500),
    );
  }
}
