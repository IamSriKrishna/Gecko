import 'package:material_ui/material_ui.dart';

class MarketWatchTrendPainter extends CustomPainter {
  final List<double> values;
  final Color color;

  const MarketWatchTrendPainter({required this.values, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    final minimum = values.reduce((a, b) => a < b ? a : b);
    final maximum = values.reduce((a, b) => a > b ? a : b);
    final range = maximum - minimum;
    final path = Path();

    for (var index = 0; index < values.length; index++) {
      final x = size.width * index / (values.length - 1);
      final normalizedY = range == 0 ? 0.5 : (values[index] - minimum) / range;
      final y = size.height * (1 - normalizedY);
      if (index == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant MarketWatchTrendPainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.color != color;
}
