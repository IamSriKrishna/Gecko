import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioClient {
  final Dio _dio;
  final bool hasApiKey;
  final String vsCurrency;
  final int marketPageSize;

  DioClient({
    required String baseUrl,
    required String apiKey,
    required this.vsCurrency,
    required this.marketPageSize,
  })
    : hasApiKey = apiKey.isNotEmpty,
      _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          sendTimeout: const Duration(seconds: 15),
          headers: {
            'Accept': 'application/json',
            if (apiKey.isNotEmpty) 'x-cg-demo-api-key': apiKey,
          },
        ),
      ) {
    if (kDebugMode) {
      _dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            debugPrint('CoinGecko request: ${options.method} ${options.path}');
            handler.next(options);
          },
          onResponse: (response, handler) {
            debugPrint('CoinGecko response: ${response.statusCode}');
            handler.next(response);
          },
          onError: (error, handler) {
            debugPrint('CoinGecko request failed: ${error.type.name}');
            handler.next(error);
          },
        ),
      );
    }
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }
}
