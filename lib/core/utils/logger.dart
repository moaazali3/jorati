import 'dart:developer' as developer;
import 'package:injectable/injectable.dart';

abstract class Logger {
  void d(String message, [dynamic error, StackTrace? stackTrace]);
  void e(String message, [dynamic error, StackTrace? stackTrace]);
  void i(String message, [dynamic error, StackTrace? stackTrace]);
}

@LazySingleton(as: Logger)
class AppLogger implements Logger {
  @override
  void d(String message, [dynamic error, StackTrace? stackTrace]) {
    developer.log(message, name: 'DEBUG', error: error, stackTrace: stackTrace);
  }

  @override
  void e(String message, [dynamic error, StackTrace? stackTrace]) {
    developer.log(message, name: 'ERROR', error: error, stackTrace: stackTrace);
  }

  @override
  void i(String message, [dynamic error, StackTrace? stackTrace]) {
    developer.log(message, name: 'INFO', error: error, stackTrace: stackTrace);
  }
}
