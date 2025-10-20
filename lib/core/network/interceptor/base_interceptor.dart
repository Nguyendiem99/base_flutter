import 'package:dio/dio.dart';

import '../../../domain/core/error/api_failures.dart';

abstract class BaseInterceptor extends InterceptorsWrapper {
  static const customLogPriority = 1;
  static const apiPriority = 96;
  static const connectivityPriority = 100;

  /// The higher the value, the higher the priority
  /// priority higher, add first
  /// priority lower, add last
  int get priority;

  void handleErrorType(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: ApiFailure.serverTimeout(),
          ),
        );
      case DioExceptionType.badResponse:
        return handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: ApiFailure.serverError(err.response?.data),
          ),
        );
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
        return handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: ApiFailure.serverError("Some thing went wrong"),
          ),
        );
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        return handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: ApiFailure.noInternet(),
          ),
        );
    }
  }
}
