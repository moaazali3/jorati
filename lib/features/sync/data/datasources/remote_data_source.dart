import 'package:injectable/injectable.dart';

abstract class RemoteDataSource {
  Future<bool> pushOutboxItems(List<Map<String, dynamic>> items);
  Future<Map<String, dynamic>> pullChanges(DateTime since);
  Future<String> generateCaregiverInviteCode();
}

@LazySingleton(as: RemoteDataSource)
class FakeRemoteDataSource implements RemoteDataSource {
  @override
  Future<bool> pushOutboxItems(List<Map<String, dynamic>> items) {
    throw Exception('Cloud sync is unavailable until a backend is configured.');
  }

  @override
  Future<Map<String, dynamic>> pullChanges(DateTime since) {
    throw Exception('Cloud sync is unavailable until a backend is configured.');
  }

  @override
  Future<String> generateCaregiverInviteCode() {
    throw Exception(
      'Caregiver invites are unavailable until a backend is configured.',
    );
  }
}
