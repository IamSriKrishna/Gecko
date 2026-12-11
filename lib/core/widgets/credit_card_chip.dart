import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CreditCardChip extends StatelessWidget {
  const CreditCardChip({super.key});

  @override
  Widget build(BuildContext context) {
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
      child: const CustomPaint(painter: _CardChipPainter()),
    );
  }
}

class _CardChipPainter extends CustomPainter {
  const _CardChipPainter();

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
