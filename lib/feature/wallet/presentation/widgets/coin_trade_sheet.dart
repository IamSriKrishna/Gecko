import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:gecko/core/controller/coin_trade_controller.dart';
import 'package:gecko/core/controller/market_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/primary_action_button.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:material_ui/material_ui.dart';

class CoinTradeSheet extends StatefulWidget {
  const CoinTradeSheet({
    super.key,
    required this.coin,
    required this.isBuy,
    required this.cashBalance,
    required this.heldQuantity,
    required this.currencyCode,
    required this.inrPerUsd,
  });

  final HomeMarketWatchCoin coin;
  final bool isBuy;
  final double cashBalance;
  final double heldQuantity;
  final String currencyCode;
  final double? inrPerUsd;

  @override
  State<CoinTradeSheet> createState() => _CoinTradeSheetState();
}

class _CoinTradeSheetState extends State<CoinTradeSheet> {
  late final CoinTradeController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CoinTradeController(
      coin: widget.coin,
      isBuy: widget.isBuy,
      cashBalance: widget.cashBalance,
      heldQuantity: widget.heldQuantity,
      currencyCode: widget.currencyCode,
      inrPerUsd: widget.inrPerUsd,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_controller.isSubmitting,
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Form(
                key: _controller.formKey,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 20.h),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '${_controller.isBuy ? 'Buy' : 'Sell'} ${_controller.coin.name}',
                        style: context.textStyles.titleLarge?.copyWith(
                          color: context.color.onPrimary,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        'Trade at the current market price.',
                        style: context.textStyles.bodySmall?.copyWith(
                          color: context.color.onSecondary,
                          fontSize: 12.sp,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _controller.isBuy
                                  ? 'Available cash'
                                  : 'Available to sell',
                              style: context.textStyles.bodySmall?.copyWith(
                                color: context.color.onSecondary,
                                fontSize: 11.sp,
                              ),
                            ),
                          ),
                          Text(
                            _controller.isBuy
                                ? _controller.maximumAmountLabel
                                : '${_controller.maximumAmountLabel} worth',
                            style: context.textStyles.bodySmall?.copyWith(
                              color: context.color.onPrimary,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          TextButton(
                            onPressed: _controller.isSubmitting
                                ? null
                                : _controller.useMaximumAmount,
                            child: const Text('Max'),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      TextFormField(
                        controller: _controller.amountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d{0,2}'),
                          ),
                        ],
                        onChanged: (_) => _controller.amountChanged(),
                        validator: _controller.validateUsdAmount,
                        decoration: InputDecoration(
                          prefixText:
                              '${MarketController.currencySymbol(_controller.currencyCode)} ',
                          labelText: 'Amount in ${_controller.currencyCode}',
                          filled: true,
                          fillColor: context.color.onSecondaryContainer,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14.r),
                            borderSide: BorderSide.none,
                          ),
                          errorStyle: TextStyle(fontSize: 11.sp),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        _controller.estimatedQuantityLabel,
                        style: context.textStyles.bodySmall?.copyWith(
                          color: context.color.secondary,
                          fontSize: 11.sp,
                        ),
                      ),
                      if (_controller.errorMessage != null) ...[
                        SizedBox(height: 10.h),
                        Text(
                          _controller.errorMessage!,
                          style: context.textStyles.bodySmall?.copyWith(
                            color: context.color.onTertiary,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                      SizedBox(height: 18.h),
                      PrimaryActionButton(
                        label: _controller.isSubmitting
                            ? 'Processing...'
                            : '${_controller.isBuy ? 'Buy' : 'Sell'} ${_controller.coin.symbol.toUpperCase()}',
                        onPressed: _controller.isSubmitting
                            ? null
                            : () async {
                                if (await _controller.submit(context) &&
                                    context.mounted) {
                                  Navigator.of(context).pop(true);
                                }
                              },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
