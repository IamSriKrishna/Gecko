import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/router/route_key.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_event.dart';
import 'package:gecko/core/controller/market_watch_controller.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_bloc.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_event.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class MarketController {
  MarketController._();

  static String compactCurrency(
    double amount, {
    required String currencyCode,
    required double? inrPerUsd,
    String sourceCurrency = 'USD',
  }) {
    final converted = convertCurrency(
      amount,
      sourceCurrency: sourceCurrency,
      targetCurrency: currencyCode,
      inrPerUsd: inrPerUsd,
    );
    if (converted == null) return '—';
    return NumberFormat.compactCurrency(
      locale: currencyCode == 'INR' ? 'en_IN' : 'en_US',
      name: currencyCode,
      symbol: currencySymbol(currencyCode),
      decimalDigits: 2,
    ).format(converted);
  }

  static String assetPrice(
    double? amount, {
    required String currencyCode,
    required String sourceCurrency,
    required double? inrPerUsd,
    int? decimalDigits,
  }) {
    if (amount == null) return '—';
    final converted = convertCurrency(
      amount,
      sourceCurrency: sourceCurrency,
      targetCurrency: currencyCode,
      inrPerUsd: inrPerUsd,
    );
    if (converted == null) return '—';
    return NumberFormat.currency(
      locale: currencyCode == 'INR' ? 'en_IN' : 'en_US',
      name: currencyCode,
      symbol: currencySymbol(currencyCode),
      decimalDigits: decimalDigits ?? (converted.abs() >= 1 ? 2 : 4),
    ).format(converted);
  }

  static String currencySymbol(String currencyCode) => switch (currencyCode) {
    'INR' => '₹',
    _ => '\$',
  };

  static double? convertCurrency(
    double amount, {
    required String sourceCurrency,
    required String targetCurrency,
    required double? inrPerUsd,
  }) {
    if (sourceCurrency == targetCurrency) return amount;
    if (inrPerUsd == null || !inrPerUsd.isFinite || inrPerUsd <= 0) {
      return null;
    }
    if (sourceCurrency == 'USD' && targetCurrency == 'INR') {
      return amount * inrPerUsd;
    }
    if (sourceCurrency == 'INR' && targetCurrency == 'USD') {
      return amount / inrPerUsd;
    }
    return null;
  }

  static String signedPercent(double? value) {
    if (value == null) return '—';
    return '${value >= 0 ? '+' : ''}${value.toStringAsFixed(2)}%';
  }

  static String percent(double value) => '${value.toStringAsFixed(2)}%';

  static Color changeColor(BuildContext context, double? change) =>
      (change ?? 0) < 0 ? context.color.onTertiary : context.color.tertiary;

  static Color sentimentColor(BuildContext context, int value) => value >= 55
      ? context.color.tertiary
      : value >= 40
      ? context.color.secondary
      : context.color.onTertiary;

  static void retryOverview(BuildContext context) {
    context.read<MarketOverviewBloc>().add(const LoadMarketOverview());
  }

  static void retryAssets(BuildContext context) {
    context.read<MarketWatchBloc>().add(const LoadMarketWatchCoins());
  }

  static void openCoinDetails(BuildContext context, MarketCoin coin) {
    context.pushNamed(
      RouteKey.coinDetails,
      extra: MarketWatchController.fromEntity(coin),
    );
  }

  static String sentimentLabel(String sentiment) {
    return sentiment
        .split('_')
        .map(
          (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1)}',
        )
        .join(' ');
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
}
