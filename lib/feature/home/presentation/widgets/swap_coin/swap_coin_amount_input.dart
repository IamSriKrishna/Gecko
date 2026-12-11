import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class SwapCoinAmountInput extends StatelessWidget {
  const SwapCoinAmountInput({
    super.key,
    required this.controller,
    required this.availableLabel,
    required this.validator,
    required this.onChanged,
    required this.onUseMaximum,
  });

  final TextEditingController controller;
  final String availableLabel;
  final FormFieldValidator<String> validator;
  final VoidCallback onChanged;
  final VoidCallback onUseMaximum;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
      decoration: BoxDecoration(
        color: context.color.onSecondaryContainer,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Amount to swap',
                  style: context.textStyles.bodySmall?.copyWith(
                    color: context.color.onSecondary,
                    fontSize: 11.sp,
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  availableLabel,
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.bodySmall?.copyWith(
                    color: context.color.onSecondary,
                    fontSize: 10.sp,
                  ),
                ),
              ),
              TextButton(onPressed: onUseMaximum, child: const Text('Max')),
            ],
          ),
          TextFormField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,8}')),
            ],
            onChanged: (_) => onChanged(),
            validator: validator,
            style: context.textStyles.headlineSmall?.copyWith(
              color: context.color.onPrimary,
              fontSize: 28.sp,
              fontWeight: FontWeight.w700,
            ),
            decoration: InputDecoration(
              hintText: '0.00',
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              errorStyle: TextStyle(fontSize: 10.sp),
            ),
          ),
        ],
      ),
    );
  }
}
