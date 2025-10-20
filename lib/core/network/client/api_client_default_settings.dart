import 'package:base_flutter/core/network/interceptor/connectivity_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../interceptor/custom_log_interceptor.dart';

class ApiClientDefaultSettings {
  ApiClientDefaultSettings._();

  // required interceptors
  static List<Interceptor> requiredInterceptors() => [
    if (kDebugMode) CustomLogInterceptor(),
    ConnectivityInterceptor(),
  ];
}
