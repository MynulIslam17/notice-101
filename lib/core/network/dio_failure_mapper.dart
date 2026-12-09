import 'package:dio/dio.dart';

import '../errors/app_failure.dart';

/// Converts a Dio error into a user-safe [AppFailure].
AppFailure mapDioException(DioException error) {
  return switch (error.type) {
    DioExceptionType.connectionError ||
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => const OfflineFailure(),
    DioExceptionType.badResponse => ServerFailure(error.response?.statusCode),
    _ => UnexpectedFailure(error),
  };
}
