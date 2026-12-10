import 'package:flutter_bloc/flutter_bloc.dart';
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
  });

  final HomeMarketWatchCoin coin;
  final bool isBuy;
  final double cashBalance;
  final double heldQuantity;

  final formKey = GlobalKey<FormState>();
  final amountController = TextEditingController();
  bool _isSubmitting = false;
  String? _errorMessage;

  double get coinPrice => coin.price ?? 0;
  double get amountUsd => double.tryParse(amountController.text.trim()) ?? 0;
  double get maximumUsdAmount => isBuy ? cashBalance : heldQuantity * coinPrice;
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;

  String get maximumAmountLabel => NumberFormat.currency(
    symbol: '\$',
    decimalDigits: 2,
  ).format(maximumUsdAmount);

  String get estimatedQuantityLabel {
    if (coinPrice <= 0 || !coinPrice.isFinite || amountUsd <= 0) {
      return 'Enter a USD amount to preview ${coin.symbol.toUpperCase()}.';
    }
    final quantity = amountUsd / coinPrice;
    return 'Estimated ${NumberFormat('0.########').format(quantity)} ${coin.symbol.toUpperCase()}';
  }

  String? validateUsdAmount(String? value) {
    final usdAmount = double.tryParse(value?.trim() ?? '');
    if (coinPrice <= 0 || !coinPrice.isFinite) {
      return 'A current ${coin.symbol.toUpperCase()} price is unavailable.';
    }
    if (usdAmount == null || !usdAmount.isFinite || usdAmount <= 0) {
      return 'Enter a USD amount greater than zero.';
    }
    if (usdAmount > maximumUsdAmount) {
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
    amountController.text = maximumUsdAmount.toStringAsFixed(2);
    amountChanged();
  }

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
