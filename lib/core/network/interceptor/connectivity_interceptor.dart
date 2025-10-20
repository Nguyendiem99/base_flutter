import 'package:dio/dio.dart';

import '../../../domain/core/error/api_failures.dart';
import '../../useful/network_connectivity.dart';
import 'base_interceptor.dart';

class ConnectivityInterceptor extends BaseInterceptor {
  @override
  int get priority => BaseInterceptor.connectivityPriority;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (NetworkConnectivity().networkStatus?.isOffline ?? false) {
      return handler.reject(
        DioException(requestOptions: options, error: ApiFailure.noInternet()),
      );
    }

    super.onRequest(options, handler);
  }
}
