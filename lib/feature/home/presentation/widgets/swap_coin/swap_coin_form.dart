import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/swap_coin_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/widgets/swap_coin/swap_coin_amount_card.dart';
import 'package:gecko/feature/home/presentation/widgets/swap_coin/swap_coin_amount_input.dart';
import 'package:gecko/feature/home/presentation/widgets/swap_coin/swap_coin_quote.dart';
import 'package:gecko/feature/home/presentation/widgets/swap_coin/swap_coin_selector.dart';
import 'package:material_ui/material_ui.dart';

class SwapCoinForm extends StatelessWidget {
  const SwapCoinForm({super.key, required this.controller});

  final SwapCoinController controller;

  @override
  Widget build(BuildContext context) {
    final source = controller.sourceCoin;
    final destination = controller.destinationCoin;

    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Swap coins',
            style: context.textStyles.titleLarge?.copyWith(
              color: context.color.onPrimary,
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Exchange an owned coin at the current market price.',
            style: context.textStyles.bodySmall?.copyWith(
              color: context.color.onSecondary,
              fontSize: 12.sp,
            ),
          ),
          SizedBox(height: 20.h),
          SwapCoinSelector(
            label: 'From your holdings',
            coins: controller.sourceCoins,
            selectedCoinId: controller.sourceCoinId,
            onChanged: controller.selectSourceCoin,
          ),
          SizedBox(height: 10.h),
          if (source != null)
            SwapCoinAmountInput(
              controller: controller.sourceQuantityController,
              availableLabel: controller.sourceAvailableLabel,
              validator: controller.validateSourceQuantity,
              onChanged: controller.sourceQuantityChanged,
              onUseMaximum: controller.useMaximumSourceQuantity,
            ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Icon(
              Icons.south_rounded,
              color: context.color.secondary,
              size: 22.r,
            ),
          ),
          SwapCoinSelector(
            label: 'Swap to',
            coins: controller.destinationCoins,
            selectedCoinId: controller.destinationCoinId,
            onChanged: controller.selectDestinationCoin,
          ),
          SizedBox(height: 10.h),
          if (destination != null)
            SwapCoinAmountCard(
              label: 'Estimated to receive',
              amount: controller.estimatedQuantityValue,
              symbol: destination.symbol.toUpperCase(),
              detail: controller.estimatedOutputLabel,
            ),
          SizedBox(height: 10.h),
          SwapCoinQuote(rateLabel: controller.rateLabel),
          if (controller.errorMessage != null) ...[
            SizedBox(height: 10.h),
            Text(
              controller.errorMessage!,
              style: context.textStyles.bodySmall?.copyWith(
                color: context.color.onTertiary,
                fontSize: 11.sp,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
