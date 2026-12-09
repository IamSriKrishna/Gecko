import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/balance_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/common/app_image_key.dart';

class OnBoardCard extends StatelessWidget {
  const OnBoardCard({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth * 0.92;

        return SizedBox(
          height: 400.h,
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                AppImageKey.vericalOval,
                color: context.color.tertiaryContainer,
                width: width * 0.85,
                fit: BoxFit.contain,
              ),

              Image.asset(
                AppImageKey.horizontalOval,
                width: width * 2,
                color: context.color.tertiaryContainer,
                fit: BoxFit.contain,
              ),

              Positioned(
                top: 20.h,
                left: 5.w,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 9.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD2B9FF),
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: Text(
                    'A NEW MONEY MINDSET',
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      color: const Color(0xFF29213D),
                    ),
                  ),
                ),
              ),

              Center(
                child: Transform.rotate(
                  angle: 0.085,
                  child: Container(
                    width: width,
                    height: width * 0.66,
                    padding: EdgeInsets.all(22.r),
                    decoration: BoxDecoration(
                      color: const Color(0xFFB8F56D),
                      borderRadius: BorderRadius.circular(25.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total balance',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: const Color(0xFF24321C),
                          ),
                        ),

                        Text(
                          '\$48,562.84',
                          style: TextStyle(
                            fontSize: 34.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF101D12),
                          ),
                        ),

                        Row(
                          children: [
                            Icon(
                              Icons.north_east,
                              size: 13.sp,
                              color: const Color(0xFF294C20),
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              '\$2,340.18 (5.06%)',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: const Color(0xFF294C20),
                              ),
                            ),
                            SizedBox(width: 7.w),
                            Text(
                              'this month',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: const Color(0xFF526348),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 12.h),

                        const Expanded(
                          child: BalanceChart(
                            values: [
                              120,
                              145,
                              130,
                              180,
                              160,
                              205,
                              175,
                              230,
                              200,
                              245,
                              215,
                              260,
                              230,
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Currency selector
              Positioned(
                top: constraints.maxHeight * 0.25,
                right: 25.w,
                child: Text(
                  'USD ⌄',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: const Color(0xFF24321C),
                  ),
                ),
              ),

              // Portfolio badge
              Positioned(
                bottom: 45.h,
                right: 10.w,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 9.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF14221E),
                    borderRadius: BorderRadius.circular(25.r),
                  ),
                  child: Text(
                    'Sample portfolio',
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: const Color(0xFFB8C2BA),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
