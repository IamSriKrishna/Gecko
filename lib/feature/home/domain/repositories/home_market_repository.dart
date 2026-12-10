import 'package:dartz/dartz.dart';
import 'package:gecko/core/error/failure.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';

abstract interface class HomeMarketRepository {
  Future<Either<Failure, List<MarketCoin>>> getMarketCoins();
}
