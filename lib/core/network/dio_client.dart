import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:medication_reminder/core/network/auth_token_manager.dart';

@singleton
class DioClient {
  DioClient(this._authTokenManager) {
    _dio = Dio(
      BaseOptions(
        baseUrl: AuthTokenManager.getDefaultServerUrl(),
        connectTimeout: const Duration(seconds: 12),
        receiveTimeout: const Duration(seconds: 12),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final serverUrl = await _authTokenManager.getServerUrl();
          if (options.baseUrl != serverUrl) {
            options.baseUrl = serverUrl;
          }

          final token = await _authTokenManager.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          if (kDebugMode) {
            log('Dio Request: ${options.method} ${options.baseUrl}${options.path}');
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
          return handler.next(error);
        },
      ),
    );
  }

  final AuthTokenManager _authTokenManager;
  late final Dio _dio;

  Dio get instance => _dio;
}
