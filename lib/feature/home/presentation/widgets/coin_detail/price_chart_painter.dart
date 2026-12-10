import 'package:material_ui/material_ui.dart';

class PriceChartPainter extends CustomPainter {
  final List<double> values;
  final Color color;
  final Color gridColor;

  const PriceChartPainter({
    required this.values,
    required this.color,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (var row = 0; row < 4; row++) {
      final y = size.height * row / 3;
      for (var x = 0.0; x < size.width; x += 8) {
        canvas.drawCircle(
          Offset(x, y),
          0.8,
          Paint()..color = gridColor.withValues(alpha: 0.6),
        );
      }
    }

    if (values.length < 2) return;

    final minimum = values.reduce((a, b) => a < b ? a : b);
    final maximum = values.reduce((a, b) => a > b ? a : b);
    final range = maximum - minimum;
    final points = <Offset>[];

    for (var index = 0; index < values.length; index++) {
      final x = size.width * index / (values.length - 1);
      final normalizedY = range == 0 ? 0.5 : (values[index] - minimum) / range;
      final y = size.height * (1 - normalizedY * 0.82) - size.height * 0.08;
      points.add(Offset(x, y));
    }

    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (final point in points.skip(1)) {
      linePath.lineTo(point.dx, point.dy);
    }

    final fillPath = Path()
      ..addPath(linePath, Offset.zero)
      ..lineTo(points.last.dx, size.height)
      ..lineTo(points.first.dx, size.height)
      ..close();
    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withValues(alpha: 0.2), color.withValues(alpha: 0.01)],
        ).createShader(Offset.zero & size),
    );
    canvas.drawPath(
      linePath,
      Paint()
        ..color = color
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
    canvas.drawCircle(
      points.last,
      7,
      Paint()..color = color.withValues(alpha: 0.18),
    );
    canvas.drawCircle(points.last, 4, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant PriceChartPainter oldDelegate) =>
      oldDelegate.values != values ||
      oldDelegate.color != color ||
      oldDelegate.gridColor != gridColor;
}
