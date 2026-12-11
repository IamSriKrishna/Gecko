import 'package:gecko/core/router/route_key.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/controller/market_watch_controller.dart';
import 'package:gecko/core/controller/market_controller.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_event.dart';
import 'package:gecko/feature/wallet/data/models/wallet_holding_view.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class WalletController {
  WalletController._();

  static List<WalletHoldingView> holdingsFor(
    Map<String, double> quantities,
    List<MarketCoin> coins,
  ) {
    final coinsById = {for (final coin in coins) coin.id: coin};
    final holdings = quantities.entries
        .map((entry) {
          final coin = coinsById[entry.key];
          return coin == null || entry.value <= 0
              ? null
              : WalletHoldingView(coin: coin, quantity: entry.value);
        })
        .whereType<WalletHoldingView>()
        .toList();
    holdings.sort(
      (first, second) => second.marketValue.compareTo(first.marketValue),
    );
    return holdings;
  }

  static double totalHoldingsValue({
    required Map<String, double> quantities,
    required List<MarketCoin> coins,
  }) {
    final holdings = holdingsFor(quantities, coins);
    return holdings.fold<double>(
      0,
      (total, holding) => total + holding.marketValue,
    );
  }

  static String formatQuantity(double quantity, String symbol) {
    final formatted = NumberFormat('0.####').format(quantity);
    return '$formatted ${symbol.toUpperCase()}';
  }

  static String formatCurrency(
    double amount, {
    required String currencyCode,
    required String sourceCurrency,
    required double? inrPerUsd,
  }) => MarketController.assetPrice(
    amount,
    currencyCode: currencyCode,
    sourceCurrency: sourceCurrency,
    inrPerUsd: inrPerUsd,
    decimalDigits: 2,
  );

  static String formatChange(double? change) {
    if (change == null) return '—';
    return '${change >= 0 ? '+' : ''}${change.toStringAsFixed(2)}%';
  }

  static Color changeColor(BuildContext context, double? change) =>
      (change ?? 0) < 0 ? context.color.onTertiary : context.color.tertiary;

  static void retryAssets(BuildContext context) {
    context.read<MarketWatchBloc>().add(const LoadMarketWatchCoins());
  }

  static Color iconColor(String coinId) => switch (coinId) {
    'bitcoin' => const Color(0xFFF7931A),
    'ethereum' => const Color(0xFF627EEA),
    'tether' => const Color(0xFF26A17B),
    'binancecoin' => const Color(0xFFF0B90B),
    'solana' => const Color(0xFF9945FF),
    'ripple' => const Color(0xFF2775CA),
    'usd-coin' => const Color(0xFF2775CA),
    'cardano' => const Color(0xFF0033AD),
    'dogecoin' => const Color(0xFFC2A633),
    'tron' => const Color(0xFFEB0029),
    _ => const Color(0xFF546E7A),
  };

  static void openCoinDetails(BuildContext context, MarketCoin coin) {
    context.pushNamed(
      RouteKey.coinDetails,
      extra: MarketWatchController.fromEntity(coin),
    );
  }
}
