import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_event.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_event.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class SwapCoinController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final sourceQuantityController = TextEditingController();

  List<MarketCoin> _coins = const [];
  Map<String, double> _holdings = const {};
  String? _sourceCoinId;
  String? _destinationCoinId;
  bool _isSubmitting = false;
  String? _errorMessage;

  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;
  bool get hasSourceHoldings => sourceCoins.isNotEmpty;
  bool get hasDestinationOptions => destinationCoins.isNotEmpty;
  String get actionLabel {
    final source = sourceCoin;
    final destination = destinationCoin;
    if (source == null || destination == null) return 'Choose coins to swap';
    return 'Swap ${source.symbol.toUpperCase()} for ${destination.symbol.toUpperCase()}';
  }

  String? get sourceCoinId => _sourceCoinId;
  String? get destinationCoinId => _destinationCoinId;
  double get sourceQuantity =>
      double.tryParse(sourceQuantityController.text.trim()) ?? 0;
  List<MarketCoin> get sourceCoins => _coins
      .where(
        (coin) => (_holdings[coin.id] ?? 0) > 0 && (coin.currentPrice ?? 0) > 0,
      )
      .toList(growable: false);
  List<MarketCoin> get destinationCoins => _coins
      .where((coin) => coin.id != _sourceCoinId && (coin.currentPrice ?? 0) > 0)
      .toList(growable: false);
  MarketCoin? get sourceCoin => _coinById(_sourceCoinId);
  MarketCoin? get destinationCoin => _coinById(_destinationCoinId);
  double get availableSourceQuantity => _holdings[_sourceCoinId] ?? 0;
  double get sourcePrice => sourceCoin?.currentPrice ?? 0;
  double get destinationPrice => destinationCoin?.currentPrice ?? 0;
  double get estimatedDestinationQuantity =>
      sourcePrice.isFinite &&
          sourcePrice > 0 &&
          destinationPrice.isFinite &&
          destinationPrice > 0
      ? sourceQuantity * sourcePrice / destinationPrice
      : 0;

  bool get canSwap =>
      sourceCoin != null &&
      destinationCoin != null &&
      sourceCoin!.id != destinationCoin!.id &&
      sourcePrice.isFinite &&
      sourcePrice > 0 &&
      destinationPrice.isFinite &&
      destinationPrice > 0 &&
      availableSourceQuantity > 0;

  String get rateLabel {
    final from = sourceCoin;
    final to = destinationCoin;
    if (from == null ||
        to == null ||
        sourcePrice <= 0 ||
        destinationPrice <= 0) {
      return 'Live exchange rate unavailable';
    }
    final rate = sourcePrice / destinationPrice;
    return '1 ${from.symbol.toUpperCase()} ≈ ${NumberFormat('0.########').format(rate)} ${to.symbol.toUpperCase()}';
  }

  String get sourceAvailableLabel {
    final coin = sourceCoin;
    return coin == null
        ? 'No selected coin balance'
        : 'Available ${_quantity(availableSourceQuantity)} ${coin.symbol.toUpperCase()}';
  }

  String get estimatedOutputLabel {
    final coin = destinationCoin;
    if (coin == null || estimatedDestinationQuantity <= 0) {
      return 'Enter an amount to preview the received quantity.';
    }
    return '${_quantity(estimatedDestinationQuantity)} ${coin.symbol.toUpperCase()}';
  }

  String get estimatedQuantityValue => estimatedDestinationQuantity > 0
      ? _quantity(estimatedDestinationQuantity)
      : '0';

  String _quantity(double value) => NumberFormat('0.########').format(value);

  void configure(List<MarketCoin> coins, Map<String, double> holdings) {
    _coins = List.unmodifiable(coins);
    _holdings = Map.unmodifiable(holdings);

    final availableSources = sourceCoins;
    if (!availableSources.any((coin) => coin.id == _sourceCoinId)) {
      _sourceCoinId = availableSources.firstOrNull?.id;
    }

    final availableDestinations = destinationCoins;
    if (!availableDestinations.any((coin) => coin.id == _destinationCoinId)) {
      _destinationCoinId = availableDestinations.firstOrNull?.id;
    }
  }

  void selectSourceCoin(String? coinId) {
    if (coinId == null || coinId == _sourceCoinId) return;
    _sourceCoinId = coinId;
    if (_destinationCoinId == coinId) {
      _destinationCoinId = destinationCoins.firstOrNull?.id;
    }
    sourceQuantityController.clear();
    _errorMessage = null;
    notifyListeners();
  }

  void selectDestinationCoin(String? coinId) {
    if (coinId == null || coinId == _destinationCoinId) return;
    _destinationCoinId = coinId;
    _errorMessage = null;
    notifyListeners();
  }

  void sourceQuantityChanged() {
    _errorMessage = null;
    notifyListeners();
  }

  void useMaximumSourceQuantity() {
    final maximum = (availableSourceQuantity * 100000000).floor() / 100000000;
    sourceQuantityController.text = maximum.toStringAsFixed(8);
    sourceQuantityChanged();
  }

  static void retryMarketData(BuildContext context) {
    context.read<MarketWatchBloc>().add(const LoadMarketWatchCoins());
  }

  String? validateSourceQuantity(String? value) {
    if (!canSwap) return 'Choose two coins with available market prices.';
    final quantity = double.tryParse(value?.trim() ?? '');
    if (quantity == null || !quantity.isFinite || quantity <= 0) {
      return 'Enter an amount greater than zero.';
    }
    if (quantity > availableSourceQuantity + 1e-12) {
      return 'Amount exceeds your available ${sourceCoin!.symbol.toUpperCase()} holding.';
    }
    return null;
  }

  Future<bool> submit(BuildContext context) async {
    if (_isSubmitting || !(formKey.currentState?.validate() ?? false)) {
      return false;
    }
    final from = sourceCoin!;
    final to = destinationCoin!;
    final dashboardBloc = context.read<DashboardBloc>();
    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();
    dashboardBloc.add(
      SwapCoins(
        sourceCoinId: from.id,
        destinationCoinId: to.id,
        sourceQuantity: sourceQuantity,
        sourceCoinPrice: sourcePrice,
        destinationCoinPrice: destinationPrice,
      ),
    );

    final result = await dashboardBloc.stream.firstWhere(
      (state) =>
          state.walletUpdateStatus == WalletUpdateStatus.success ||
          state.walletUpdateStatus == WalletUpdateStatus.failure,
    );
    _isSubmitting = false;
    if (result.walletUpdateStatus == WalletUpdateStatus.success) {
      sourceQuantityController.clear();
      notifyListeners();
      return true;
    }

    _errorMessage = result.walletUpdateError ?? 'Swap could not be completed.';
    notifyListeners();
    return false;
  }

  MarketCoin? _coinById(String? coinId) {
    if (coinId == null) return null;
    for (final coin in _coins) {
      if (coin.id == coinId) return coin;
    }
    return null;
  }

  @override
  void dispose() {
    sourceQuantityController.dispose();
    super.dispose();
  }
}
