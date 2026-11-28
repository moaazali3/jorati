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
  Future<Map<String, dynamic>> getPatientDashboard(String patientId, {DateTime? date});
  Future<bool> markPatientDoseTaken({
    required String patientId,
    required String doseId,
    String? note,
  });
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
  Future<Map<String, dynamic>> getPatientDashboard(String patientId, {DateTime? date}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (date != null) {
        queryParams['date'] = date.toUtc().toIso8601String();
      }
      final response = await _dio.get<Map<String, dynamic>>(
        '/api/v1/caregivers/patients/$patientId/dashboard',
        queryParameters: queryParams,
      );
      return response.data ?? {};
    } on DioException catch (e) {
      log('getPatientDashboard error: ${e.message}');
      throw Exception(_handleDioError(e));
    }
  }

  @override
  Future<bool> markPatientDoseTaken({
    required String patientId,
    required String doseId,
    String? note,
  }) async {
    try {
      final response = await _dio.post<dynamic>(
        '/api/v1/caregivers/patients/$patientId/doses/$doseId/mark-taken',
        data: {'note': note},
      );
      return response.statusCode == 200 || response.statusCode == 204;
    } on DioException catch (e) {
      log('markPatientDoseTaken error: ${e.message}');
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

    // Fall back to readable messages per status code so raw Dio/HTTP text never
    // reaches the UI (e.g. a 404 from a route that does not match).
    switch (e.response?.statusCode) {
      case 400:
        return 'البيانات المرسلة غير صحيحة. يرجى المحاولة مرة أخرى.';
      case 401:
        return 'انتهت جلسة الدخول. يرجى تسجيل الدخول من جديد.';
      case 403:
        return 'لا تملك صلاحية الوصول إلى بيانات هذا المريض.';
      case 404:
        return 'لم يتم العثور على بيانات المريض. تأكد من أن الحساب مرتبط بك.';
      case 409:
        return 'تم تنفيذ هذا الإجراء بالفعل.';
      default:
        break;
    }
    if (e.response?.statusCode != null && e.response!.statusCode! >= 500) {
      return 'حدث خطأ في الخادم. يرجى المحاولة بعد قليل.';
    }
    return 'حدث خطأ غير متوقع أثناء الاتصال بالخادم.';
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
  Future<Map<String, dynamic>> getPatientDashboard(String patientId, {DateTime? date}) async => {
        'patientId': patientId,
        'fullName': 'والد تجريبي (الحاج أحمد)',
        'email': 'father@test.com',
        'totalDosesToday': 3,
        'takenDosesCount': 1,
        'missedDosesCount': 1,
        'pendingDosesCount': 1,
        'hasCriticalAlert': true,
        'doses': [
          {
            'doseId': 'mock-dose-1',
            'medicationId': 'med-1',
            'medicationName': 'كونكور (Concor 5mg)',
            'strength': '5mg',
            'doseAmount': 1.0,
            'doseUnit': 'قرص',
            'isCritical': true,
            'scheduledAtUtc': DateTime.now().toUtc().toIso8601String(),
            'localWallClock': '08:00 ص',
            'status': 'Missed',
            'narrative': '🚨 تنبيه حرج: تم إغلاق المنبه وتخطي الجرعة دون أخذ الدواء!',
          },
          {
            'doseId': 'mock-dose-2',
            'medicationId': 'med-2',
            'medicationName': 'جلوكوفاج (Glucophage 500mg)',
            'strength': '500mg',
            'doseAmount': 1.0,
            'doseUnit': 'قرص',
            'isCritical': false,
            'scheduledAtUtc': DateTime.now().toUtc().toIso8601String(),
            'localWallClock': '01:00 م',
            'status': 'Taken',
            'narrative': 'تم أخذ الدواء بنجاح في موعده (01:05 م)',
          },
          {
            'doseId': 'mock-dose-3',
            'medicationId': 'med-3',
            'medicationName': 'أوميجا 3 (Omega 3)',
            'strength': '1000mg',
            'doseAmount': 1.0,
            'doseUnit': 'كبسولة',
            'isCritical': false,
            'scheduledAtUtc': DateTime.now().toUtc().add(const Duration(hours: 4)).toIso8601String(),
            'localWallClock': '08:00 م',
            'status': 'Pending',
            'narrative': 'في الانتظار - موعد التذكير: 08:00 م',
          },
        ],
      };

  @override
  Future<bool> markPatientDoseTaken({
    required String patientId,
    required String doseId,
    String? note,
  }) async =>
      true;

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
