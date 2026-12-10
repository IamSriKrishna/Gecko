import 'package:dartz/dartz.dart';
import 'package:gecko/core/error/failure.dart';
import 'package:gecko/core/usecase/use_case.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:gecko/feature/home/domain/repositories/home_market_repository.dart';

class GetMarketCoins implements UseCase<List<MarketCoin>, NoParams> {
  final HomeMarketRepository repository;

  const GetMarketCoins(this.repository);

  @override
  Future<Either<Failure, List<MarketCoin>>> call(NoParams params) {
    return repository.getMarketCoins();
  }
}
