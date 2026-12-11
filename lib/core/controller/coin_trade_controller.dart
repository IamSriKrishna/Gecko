import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/controller/market_controller.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_event.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class CoinTradeController extends ChangeNotifier {
  CoinTradeController({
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

  final formKey = GlobalKey<FormState>();
  final amountController = TextEditingController();
  bool _isSubmitting = false;
  String? _errorMessage;

  double get coinPrice =>
      MarketController.convertCurrency(
        coin.price ?? 0,
        sourceCurrency: coin.quoteCurrency,
        targetCurrency: 'USD',
        inrPerUsd: inrPerUsd,
      ) ??
      0;
  double get amountUsd {
    final amount = double.tryParse(amountController.text.trim()) ?? 0;
    return MarketController.convertCurrency(
          amount,
          sourceCurrency: currencyCode,
          targetCurrency: 'USD',
          inrPerUsd: inrPerUsd,
        ) ??
        0;
  }

  double get maximumUsdAmount => isBuy ? cashBalance : heldQuantity * coinPrice;
  double get maximumDisplayAmount => _roundDownToMinorUnit(
    MarketController.convertCurrency(
          maximumUsdAmount,
          sourceCurrency: 'USD',
          targetCurrency: currencyCode,
          inrPerUsd: inrPerUsd,
        ) ??
        0,
  );
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;

  String get maximumAmountLabel => MarketController.assetPrice(
    maximumDisplayAmount,
    currencyCode: currencyCode,
    sourceCurrency: currencyCode,
    inrPerUsd: inrPerUsd,
    decimalDigits: 2,
  );

  String get estimatedQuantityLabel {
    if (coinPrice <= 0 || !coinPrice.isFinite || amountUsd <= 0) {
      return 'Enter an amount in $currencyCode to preview ${coin.symbol.toUpperCase()}.';
    }
    final quantity = amountUsd / coinPrice;
    return 'Estimated ${NumberFormat('0.########').format(quantity)} ${coin.symbol.toUpperCase()}';
  }

  String? validateUsdAmount(String? value) {
    final displayAmount = double.tryParse(value?.trim() ?? '');
    final usdAmount = displayAmount == null
        ? null
        : MarketController.convertCurrency(
            displayAmount,
            sourceCurrency: currencyCode,
            targetCurrency: 'USD',
            inrPerUsd: inrPerUsd,
          );
    if (coinPrice <= 0 || !coinPrice.isFinite) {
      return 'A current ${coin.symbol.toUpperCase()} price is unavailable.';
    }
    if (usdAmount == null || !usdAmount.isFinite || usdAmount <= 0) {
      return 'Enter an amount in $currencyCode greater than zero.';
    }
    if (usdAmount > maximumUsdAmount + 1e-9) {
      return isBuy
          ? 'Amount exceeds your available wallet balance.'
          : 'Amount exceeds the value of your ${coin.symbol.toUpperCase()} holding.';
    }
    return null;
  }

  void amountChanged() {
    _errorMessage = null;
    notifyListeners();
  }

  void useMaximumAmount() {
    amountController.text = maximumDisplayAmount.toStringAsFixed(2);
    amountChanged();
  }

  double _roundDownToMinorUnit(double amount) =>
      (amount * 100 + 1e-9).floorToDouble() / 100;

  Future<bool> submit(BuildContext context) async {
    if (_isSubmitting || !formKey.currentState!.validate()) return false;

    final dashboardBloc = context.read<DashboardBloc>();
    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();
    dashboardBloc.add(
      TradeCoin(
        coinId: coin.id,
        usdAmount: amountUsd,
        coinPrice: coinPrice,
        isBuy: isBuy,
      ),
    );

    final result = await dashboardBloc.stream.firstWhere(
      (state) =>
          state.walletUpdateStatus == WalletUpdateStatus.success ||
          state.walletUpdateStatus == WalletUpdateStatus.failure,
    );
    _isSubmitting = false;
    if (result.walletUpdateStatus == WalletUpdateStatus.success) {
      notifyListeners();
      return true;
    }

    _errorMessage = result.walletUpdateError ?? 'Trade could not be completed.';
    notifyListeners();
    return false;
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }
}
