import 'package:dio/dio.dart';
import 'package:e_commerce/core/api/AppEndpoint.dart';
import 'package:e_commerce/core/cache/cacheHelper.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = CacheHelper().getData(key: GeneralKey.token);

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    super.onRequest(options, handler);
  }
}
