import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_event.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:gecko/feature/wallet/presentation/widgets/coin_trade_sheet.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class CoinDetailController extends ChangeNotifier {
  CoinDetailController(this.coin);

  static const periods = ['1H', '24H', '7D'];

  final HomeMarketWatchCoin coin;
  int _selectedPeriod = 1;

  int get selectedPeriod => _selectedPeriod;

  double? get selectedChange => switch (_selectedPeriod) {
    0 => coin.changePercent1h,
    1 => coin.changePercent,
    2 => coin.changePercent7d,
    _ => null,
  };

  List<double> get chartValues => switch (_selectedPeriod) {
    0 =>
      coin.trend.length > 1
          ? coin.trend.sublist(coin.trend.length - 2)
          : coin.trend,
    1 =>
      coin.trend.length > 24
          ? coin.trend.sublist(coin.trend.length - 24)
          : coin.trend,
    2 => coin.trend,
    _ => const <double>[],
  };

  List<String> get chartLabels => switch (_selectedPeriod) {
    0 => ['60m', 'Now'],
    1 => ['24h', '18h', '12h', '6h', 'Now'],
    2 => ['7d', '5d', '3d', '1d', 'Now'],
    _ => const <String>[],
  };

  String get priceLabel {
    if (coin.price == null) return '—';
    return NumberFormat.currency(
      symbol: coin.currencySymbol,
      decimalDigits:
          coin.priceDecimalDigits ?? (coin.price!.abs() >= 1 ? 2 : 4),
    ).format(coin.price);
  }

  String? get formattedChangeLabel {
    final change = selectedChange;
    if (change == null) return null;
    final formattedValue = _selectedPeriod == 1 && coin.priceChange24h != null
        ? NumberFormat.currency(
            symbol: coin.currencySymbol,
            decimalDigits: 2,
          ).format(coin.priceChange24h!.abs())
        : null;
    final percentage = '${change >= 0 ? '+' : ''}${change.toStringAsFixed(2)}%';
    return '${formattedValue == null ? '' : '$formattedValue '}$percentage';
  }

  String get periodDescription => switch (_selectedPeriod) {
    0 => 'past 1 hour',
    1 => 'past 24 hours',
    2 => 'past 7 days',
    _ => 'selected period',
  };

  String get unavailablePeriodLabel => switch (_selectedPeriod) {
    0 => '1H',
    1 => '24H',
    2 => '7D',
    _ => 'Selected period',
  };

  void selectPeriod(int index) {
    if (index == _selectedPeriod) {
      return;
    }
    _selectedPeriod = index;
    notifyListeners();
  }

  void goBack(BuildContext context) {
    Navigator.of(context).maybePop();
  }

  void toggleFavorite(BuildContext context) {
    context.read<MarketWatchBloc>().add(ToggleFavoriteCoin(coin.id));
  }

  Future<void> showTradeSheet(
    BuildContext context, {
    required bool isBuy,
  }) async {
    final dashboardState = context.read<DashboardBloc>().state;
    final completed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      builder: (_) => CoinTradeSheet(
        coin: coin,
        isBuy: isBuy,
        cashBalance: dashboardState.balance,
        heldQuantity: dashboardState.holdings[coin.id] ?? 0,
      ),
    );

    if (completed == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${isBuy ? 'Bought' : 'Sold'} ${coin.symbol.toUpperCase()} successfully.',
          ),
        ),
      );
    }
  }
}
