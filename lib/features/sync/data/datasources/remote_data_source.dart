import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:medication_reminder/core/network/auth_token_manager.dart';
import 'package:medication_reminder/core/network/dio_client.dart';

abstract class RemoteDataSource {
  Future<bool> pushOutboxItems(List<Map<String, dynamic>> items);
  Future<Map<String, dynamic>> pullChanges(DateTime since);
  Future<String> generateCaregiverInviteCode();
  Future<bool> acceptCaregiverInvite(String code);
  Future<List<Map<String, dynamic>>> getCaregiverPatients();
  Future<Map<String, dynamic>> login(String email, String password);
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String fullName,
    String? phoneNumber,
  });
}

@LazySingleton(as: RemoteDataSource)
class HttpRemoteDataSource implements RemoteDataSource {
  HttpRemoteDataSource(this._dioClient, this._tokenManager);

  final DioClient _dioClient;
  final AuthTokenManager _tokenManager;

  Dio get _dio => _dioClient.instance;

  @override
  Future<bool> pushOutboxItems(List<Map<String, dynamic>> items) async {
    try {
      final response = await _dio.post<dynamic>(
        '/api/v1/sync/push',
        data: items,
      );
      return response.statusCode == 200 || response.statusCode == 204;
    } on DioException catch (e) {
      log('pushOutboxItems error: ${e.message}');
      throw Exception(_handleDioError(e));
    }
  }

  @override
  Future<Map<String, dynamic>> pullChanges(DateTime since) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/api/v1/sync/pull',
        queryParameters: {'since': since.toUtc().toIso8601String()},
      );
      final data = response.data ?? {};
      // Ensure compatibility with both naming conventions
      data['serverTimestamp'] =
          data['serverTimestampUtc'] ?? data['serverTimestamp'];
      return data;
    } on DioException catch (e) {
      log('pullChanges error: ${e.message}');
      throw Exception(_handleDioError(e));
    }
  }

  @override
  Future<String> generateCaregiverInviteCode() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/api/v1/caregivers/invites',
        data: {'role': 'ReadOnly'},
      );
      final code = response.data?['inviteCode'] as String?;
      if (code != null && code.isNotEmpty) {
        return code;
      }
      throw Exception('Server did not return an invite code.');
    } on DioException catch (e) {
      log('generateCaregiverInviteCode error: ${e.message}');
      throw Exception(_handleDioError(e));
    }
  }

  @override
  Future<bool> acceptCaregiverInvite(String code) async {
    try {
      final response = await _dio.post<dynamic>(
        '/api/v1/caregivers/accept',
        data: {'inviteCode': code.trim()},
      );
      return response.statusCode == 200 || response.statusCode == 204;
    } on DioException catch (e) {
      log('acceptCaregiverInvite error: ${e.message}');
      throw Exception(_handleDioError(e));
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getCaregiverPatients() async {
    try {
      final response = await _dio.get<List<dynamic>>(
        '/api/v1/caregivers/patients',
      );
      final list = response.data ?? [];
      return list.cast<Map<String, dynamic>>();
    } on DioException catch (e) {
      log('getCaregiverPatients error: ${e.message}');
      throw Exception(_handleDioError(e));
    }
  }

  @override
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/api/v1/auth/login',
        data: {
          'email': email.trim().toLowerCase(),
          'password': password,
        },
      );
      final data = response.data ?? {};
      final token = data['token'] as String?;
      if (token != null) {
        await _tokenManager.saveUser(
          id: data['userId']?.toString() ?? '',
          email: data['email']?.toString() ?? email,
          name: data['fullName']?.toString() ?? '',
          token: token,
        );
      }
      return data;
    } on DioException catch (e) {
      log('login error: ${e.message}');
      throw Exception(_handleDioError(e));
    }
  }

  @override
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String fullName,
    String? phoneNumber,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/api/v1/auth/register',
        data: {
          'email': email.trim().toLowerCase(),
          'password': password,
          'fullName': fullName.trim(),
          'phoneNumber': phoneNumber?.trim(),
          'preferredLanguage': 'ar',
          'timezoneId': 'Africa/Cairo',
        },
      );
      final data = response.data ?? {};
      final token = data['token'] as String?;
      if (token != null) {
        await _tokenManager.saveUser(
          id: data['userId']?.toString() ?? '',
          email: data['email']?.toString() ?? email,
          name: data['fullName']?.toString() ?? fullName,
          token: token,
        );
      }
      return data;
    } on DioException catch (e) {
      log('register error: ${e.message}');
      throw Exception(_handleDioError(e));
    }
  }

  String _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout) {
      return 'تعذر الاتصال بالخادم. يرجى التأكد من تشغيل السيرفر أو الاتصال بالإنترنت.';
    }
    if (e.response?.data is Map) {
      final map = e.response!.data as Map;
      if (map.containsKey('detail')) return map['detail'].toString();
      if (map.containsKey('message')) return map['message'].toString();
      if (map.containsKey('title')) return map['title'].toString();
    }
    return e.message ?? 'حدث خطأ غير متوقع أثناء الاتصال بالخادم.';
  }
}

class FakeRemoteDataSource implements RemoteDataSource {
  @override
  Future<bool> pushOutboxItems(List<Map<String, dynamic>> items) async => true;

  @override
  Future<Map<String, dynamic>> pullChanges(DateTime since) async => {
        'serverTimestamp': DateTime.now().toUtc().toIso8601String(),
        'medications': <Map<String, dynamic>>[],
        'doseEvents': <Map<String, dynamic>>[],
        'deletedMedicationIds': <String>[],
      };

  @override
  Future<String> generateCaregiverInviteCode() async => 'JR-DEMO-CODE';

  @override
  Future<bool> acceptCaregiverInvite(String code) async => true;

  @override
  Future<List<Map<String, dynamic>>> getCaregiverPatients() async =>
      <Map<String, dynamic>>[];

  @override
  Future<Map<String, dynamic>> login(String email, String password) async => {
        'userId': 'mock-user-id',
        'email': email,
        'fullName': 'Mock User',
        'token': 'mock-jwt-token',
      };

  @override
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String fullName,
    String? phoneNumber,
  }) async =>
      {
        'userId': 'mock-user-id',
        'email': email,
        'fullName': fullName,
        'token': 'mock-jwt-token',
      };
}
