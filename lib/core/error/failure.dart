import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  const Failure({required this.message});
  final String message;

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure({super.message = 'Server Error'});
}

class CacheFailure extends Failure {
  const CacheFailure({super.message = 'Cache Error'});
}

class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'Network Error'});
}

class UnknownFailure extends Failure {
  const UnknownFailure({super.message = 'Unknown Error'});
}
