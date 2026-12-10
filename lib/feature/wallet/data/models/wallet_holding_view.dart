import 'package:gecko/feature/home/domain/entities/market_coin.dart';

class WalletHoldingView {
  const WalletHoldingView({required this.coin, required this.quantity});

  final MarketCoin coin;
  final double quantity;

  double get marketValue => quantity * (coin.currentPrice ?? 0);
}
