import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:vault_guard/core/routes/app_routes.dart';

import 'handle_error.dart';

class API {
  static final Dio _dio =
      Dio(
          BaseOptions(
            baseUrl: 'https://vault-guard-backend.onrender.com/api',
            // connectTimeout: const Duration(seconds: 30),
            // receiveTimeout: const Duration(seconds: 30),
            // sendTimeout: const Duration(seconds: 30),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        )
        // ..interceptors.add(
        //   PrettyDioLogger(
        //     requestHeader: true,
        //     requestBody: true,
        //     responseBody: true,
        //     responseHeader: false,
        //     error: true,
        //     compact: true,
        //     maxWidth: 120,
        //   ),
        // );
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              return handler.next(options);
            },

            onResponse: (response, handler) {
              return handler.next(response);
            },

            onError: (DioException e, handler) {
              final statusCode = e.response?.statusCode;

              // 🚨 GLOBAL 401 HANDLING
              if (statusCode == 401) {
                API.clearToken();

                navigatorKey.currentState?.pushNamedAndRemoveUntil(
                  '/login',
                  (route) => false,
                );
              }

              return handler.next(e);
            },
          ),
        );

  static Dio get dio => _dio;

  // Future<Response> get(
  //   String endpoint, {
  //   Map<String, dynamic>? queryParameters,
  //   Options? options,
  // }) async {
  //   return await _dio.get(
  //     endpoint,
  //     queryParameters: queryParameters,
  //     options: options,
  //   );
  // }

  // Future<Response> post(
  //   String endpoint, {
  //   dynamic data,
  //   Map<String, dynamic>? queryParameters,
  //   Options? options,
  // }) async {
  //   return await _dio.post(
  //     endpoint,
  //     data: data,
  //     queryParameters: queryParameters,
  //     options: options,
  //   );
  // }

  // Future<Response> put(
  //   String endpoint, {
  //   dynamic data,
  //   Map<String, dynamic>? queryParameters,
  //   Options? options,
  // }) async {
  //   return await _dio.put(
  //     endpoint,
  //     data: data,
  //     queryParameters: queryParameters,
  //     options: options,
  //   );
  // }

  // Future<Response> delete(
  //   String endpoint, {
  //   dynamic data,
  //   Map<String, dynamic>? queryParameters,
  //   Options? options,
  // }) async {
  //   return await _dio.delete(
  //     endpoint,
  //     data: data,
  //     queryParameters: queryParameters,
  //     options: options,
  //   );
  // }

  // // ✅ PATCH METHOD
  // Future<Response> patch(
  //   String endpoint, {
  //   dynamic data,
  //   Map<String, dynamic>? queryParameters,
  //   Options? options,
  // }) async {
  //   return await _dio.patch(
  //     endpoint,
  //     data: data,
  //     queryParameters: queryParameters,
  //     options: options,
  //   );
  // }

  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.get(
        endpoint,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      // ❌ DO NOT throw Exception for badResponse
      if (e.response != null) {
        return e.response!;
      }

      throw Exception(handleError(e)); // only for network errors
    }
  }

  Future<Response> post(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      // ❌ DO NOT throw Exception for badResponse
      if (e.response != null) {
        return e.response!;
      }

      throw Exception(handleError(e)); // only for network errors
    }
  }

  Future<Response> put(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.put(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      // ❌ DO NOT throw Exception for badResponse
      if (e.response != null) {
        return e.response!;
      }

      throw Exception(handleError(e)); // only for network errors
    }
  }

  Future<Response> delete(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.delete(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      // ❌ DO NOT throw Exception for badResponse
      if (e.response != null) {
        return e.response!;
      }

      throw Exception(handleError(e)); // only for network errors
    }
  }

  Future<Response> patch(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.patch(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      // ❌ DO NOT throw Exception for badResponse
      if (e.response != null) {
        return e.response!;
      }

      throw Exception(handleError(e)); // only for network errors
    }
  }

  static void updateToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  static void clearToken() {
    _dio.options.headers.remove('Authorization');
  }
}
