import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CreditCardNetworkMark extends StatelessWidget {
  const CreditCardNetworkMark({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 31.w,
      height: 18.h,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            child: Container(
              width: 17.r,
              height: 17.r,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFEF6A62),
              ),
            ),
          ),
          Positioned(
            left: 11.r,
            child: Container(
              width: 17.r,
              height: 17.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFFC45B).withValues(alpha: 0.9),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
