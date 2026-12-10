import 'package:dartz/dartz.dart';
import 'package:gecko/core/error/failure.dart';
import 'package:gecko/core/usecase/use_case.dart';
import 'package:gecko/feature/market/domain/entities/market_overview.dart';
import 'package:gecko/feature/market/domain/repositories/market_overview_repository.dart';

class GetMarketOverview implements UseCase<MarketOverview, NoParams> {
  final MarketOverviewRepository _repository;

  const GetMarketOverview(this._repository);

  @override
  Future<Either<Failure, MarketOverview>> call(NoParams params) {
    return _repository.getMarketOverview();
  }
}
