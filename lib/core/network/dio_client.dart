import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@singleton
class DioClient {
  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.medicationreminder.example.com',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Authorization'] = 'Bearer fake_jwt_token';
          if (kDebugMode) {
            log('Dio Request: ${options.method} ${options.uri}');
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            log('Dio Response [${response.statusCode}]: ${response.requestOptions.uri}');
          }
          return handler.next(response);
        },
        onError: (error, handler) async {
          if (kDebugMode) {
            log('Dio Error: ${error.message} on ${error.requestOptions.uri}');
          }
          if (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.connectionError) {
            log('Network error detected, scheduling retry...');
          }
          return handler.next(error);
        },
      ),
    );
  }

  late final Dio _dio;

  Dio get instance => _dio;
}
