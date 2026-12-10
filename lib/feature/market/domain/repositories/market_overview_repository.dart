import 'package:dartz/dartz.dart';
import 'package:gecko/core/error/failure.dart';
import 'package:gecko/feature/market/domain/entities/market_overview.dart';

abstract interface class MarketOverviewRepository {
  Future<Either<Failure, MarketOverview>> getMarketOverview();
}
