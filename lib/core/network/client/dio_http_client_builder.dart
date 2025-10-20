import 'package:base_flutter/config.dart';
import 'package:base_flutter/core/network/client/api_client_default_settings.dart';
import 'package:base_flutter/core/network/interceptor/base_interceptor.dart';
import 'package:dartx/dartx.dart';
import 'package:dio/dio.dart';

class DioHttpClientBuilder {
  static Dio createDio({
    BaseOptions? options,
    List<Interceptor> Function(Dio dio)? interceptors,
    required BaseConfig config,
  }) {
    final Dio dio = Dio(
      BaseOptions(
        contentType: options?.contentType ?? config.contentType,
        receiveTimeout:
            options?.receiveTimeout ??
            Duration(milliseconds: config.httpSendTimeout),
        connectTimeout:
            options?.connectTimeout ??
            Duration(milliseconds: config.httpConnectTimeout),
        sendTimeout:
            options?.sendTimeout ??
            Duration(milliseconds: config.httpSendTimeout),
      ),
    );

    final List<Interceptor> sortedInterceptors =
        [
            ...ApiClientDefaultSettings.requiredInterceptors(),
            ...?interceptors?.call(dio),
          ]
          ..distinct()
          ..sortedByDescending(
            (element) => element is BaseInterceptor ? element.priority : -1,
          );

    dio.interceptors.addAll(sortedInterceptors);
    return dio;
  }

  static Dio createDioFormUrlencoded({
    BaseOptions? options,
    List<Interceptor> Function(Dio dio)? interceptors,
    required BaseConfig config,
  }) {
    final Dio dio = Dio(
      BaseOptions(
        contentType: options?.contentType ?? config.contentType,
        receiveTimeout:
            options?.receiveTimeout ??
            Duration(milliseconds: config.httpSendTimeout),
        connectTimeout:
            options?.connectTimeout ??
            Duration(milliseconds: config.httpConnectTimeout),
        sendTimeout:
            options?.sendTimeout ??
            Duration(milliseconds: config.httpSendTimeout),
      ),
    );

    final List<Interceptor> sortedInterceptors =
        [
            ...ApiClientDefaultSettings.requiredInterceptors(),
            ...?interceptors?.call(dio),
          ]
          ..distinct()
          ..sortedByDescending(
            (element) => element is BaseInterceptor ? element.priority : -1,
          );

    dio.interceptors.addAll(sortedInterceptors);
    return dio;
  }
}
