import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gecko/core/error/failure.dart';
import 'package:gecko/core/error/market_data_exception.dart';
import 'package:gecko/feature/home/data/datasources/home_market_remote_data_source.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:gecko/feature/home/domain/repositories/home_market_repository.dart';

class HomeMarketRepositoryImpl implements HomeMarketRepository {
  final HomeMarketRemoteDataSource remoteDataSource;

  const HomeMarketRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<MarketCoin>>> getMarketCoins() async {
    try {
      final coins = await remoteDataSource.getMarketCoins();
      return Right(coins);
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
    }
  }
}
