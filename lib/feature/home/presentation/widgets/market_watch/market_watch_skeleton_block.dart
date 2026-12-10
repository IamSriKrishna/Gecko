import 'package:material_ui/material_ui.dart';

class MarketWatchSkeletonBlock extends StatelessWidget {
  final double width;
  final double height;
  final double radius;

  const MarketWatchSkeletonBlock({
    super.key,
    required this.width,
    required this.height,
    required this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
