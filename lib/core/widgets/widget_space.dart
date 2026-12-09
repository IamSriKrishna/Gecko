import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WidgetSpace extends StatelessWidget {
  final double height;
  final double width;
  final bool isSliver;

  const WidgetSpace({
    super.key,
    this.height = 0,
    this.width = 0,
    this.isSliver = false,
  });

  @override
  Widget build(BuildContext context) {
    final space = SizedBox(height: height.h, width: width.w);
    return isSliver ? SliverToBoxAdapter(child: space) : space;
  }
}
