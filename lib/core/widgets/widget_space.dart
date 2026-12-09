import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WidgetSpace extends StatelessWidget {
  final double height;
  final double width;
  const new({super.key, this.height = 0, this.width = 0});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height.h, width: width.w);
  }
}
