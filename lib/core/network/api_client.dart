import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:wedding/core/config/environment_config.dart';
import 'package:wedding/core/error/exceptions.dart';

class ApiClient {
  ApiClient({Dio? dio}) : _dio = dio ?? _createDio();

  final Dio _dio;

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: EnvironmentConfig.current.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 20),
        headers: {'Accept': 'application/json'},
      ),
    );
    if (kDebugMode) {
      dio.interceptors
          .add(LogInterceptor(requestBody: true, responseBody: true));
    }
    return dio;
  }

  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? query,
    required T Function(dynamic json) fromJson,
  }) =>
      _request(() => _dio.get(path, queryParameters: query), fromJson);

  Future<T> post<T>(
    String path, {
    dynamic body,
    required T Function(dynamic json) fromJson,
  }) =>
      _request(() => _dio.post(path, data: body), fromJson);

  Future<T> put<T>(
    String path, {
    dynamic body,
    required T Function(dynamic json) fromJson,
  }) =>
      _request(() => _dio.put(path, data: body), fromJson);

  Future<T> delete<T>(
    String path, {
    required T Function(dynamic json) fromJson,
  }) =>
      _request(() => _dio.delete(path), fromJson);

  Future<T> _request<T>(
    Future<Response<dynamic>> Function() call,
    T Function(dynamic json) fromJson,
  ) async {
    try {
      final response = await call();
      return fromJson(response.data);
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionError:
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          throw const NetworkException();
        default:
          final code = e.response?.statusCode;
          throw ServerException(
            code != null
                ? 'Server error ($code)'
                : (e.message ?? 'Server error'),
          );
      }
    }
  }
}
