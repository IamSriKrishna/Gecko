import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gecko/core/error/failure.dart';
import 'package:gecko/core/error/market_data_exception.dart';
import 'package:gecko/feature/market/data/datasource/market_overview_remote_data_source.dart';
import 'package:gecko/feature/market/domain/entities/market_overview.dart';
import 'package:gecko/feature/market/domain/repositories/market_overview_repository.dart';

class MarketOverviewRepositoryImpl implements MarketOverviewRepository {
  const MarketOverviewRepositoryImpl({required this.remoteDataSource});

  final MarketOverviewRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, MarketOverview>> getMarketOverview() async {
    try {
      return Right(await remoteDataSource.getMarketOverview());
    } on DioException catch (error) {
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.sendTimeout) {
        return const Left(
          TimeoutFailure('CoinGecko took too long to respond. Please retry.'),
        );
      }

      final statusCode = error.response?.statusCode;
      if (statusCode != null) {
        return Left(
          ServerFailure(
            'CoinGecko returned HTTP $statusCode. Please try again later.',
          ),
        );
      }

      return const Left(
        NetworkFailure(
          'Could not connect to CoinGecko. Check your connection.',
        ),
      );
    } on TimeoutException {
      return const Left(
        TimeoutFailure('CoinGecko took too long to respond. Please retry.'),
      );
    } on MarketDataException catch (error) {
      if (error.message.contains('COINGECKO_DEMO_API_KEY')) {
        return Left(ConfigurationFailure(error.message));
      }
      return Left(ServerFailure(error.message));
    } on FormatException catch (error) {
      return Left(DataFailure('Could not read market data: ${error.message}'));
    } on Object catch (error) {
      return Left(UnexpectedFailure('Could not load market data: $error'));
    }
  }
}
