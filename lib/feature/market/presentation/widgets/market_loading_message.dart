import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class MarketLoadingMessage extends StatelessWidget {
  const MarketLoadingMessage({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 18.h),
      child: Center(
        child: Text(
          message,
          style: context.textStyles.bodySmall?.copyWith(
            color: context.color.onSecondary,
            fontSize: 11.sp,
          ),
        ),
      ),
    );
  }
}
