import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/common/app_image_key.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/widget_space.dart';

class HomeOptions extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _HomeOptionWidget(title: "Add Money", image: AppImageKey.add),
            _HomeOptionWidget(title: "Send", image: AppImageKey.send),
            _HomeOptionWidget(title: "swap", image: AppImageKey.swap),
          ],
        ),
      ),
    );
  }
}

class _HomeOptionWidget extends StatelessWidget {
  final String image;
  final String title;
  const new({required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          Container(
            height: 46.h,
            width: 46.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              color: context.color.onTertiaryContainer,
            ),
            child: Center(
              child: Image.asset(
                image,
                height: 22.h,
                width: 22.w,
                color: context.color.onPrimary,
              ),
            ),
          ),
          WidgetSpace(height: 10.h),
          Text(
            title,
            style: context.textStyles.titleMedium?.copyWith(
              fontSize: 12.sp,
              color: context.color.onPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
