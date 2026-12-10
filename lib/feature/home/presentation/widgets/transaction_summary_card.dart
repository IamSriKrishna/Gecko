import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class TransactionSummaryCard extends StatelessWidget {
  final List<Widget> children;

  const TransactionSummaryCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: context.color.onSecondaryContainer,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(children: children),
    );
  }
}
