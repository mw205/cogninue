import 'package:cogninue/core/utils/constants/app_strings.dart';
import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';

class DioConfig {
  DioConfig._() {
    _dio = getDio();
  }
  static DioConfig instance = DioConfig._();
  static const Duration _timeOut = Duration(seconds: 10000);

  late final Dio _dio;
  Dio get dio => _dio;

  Dio getDio() {
    final cacheOptions = CacheOptions(
      store: MemCacheStore(),
      policy: CachePolicy.request,
      hitCacheOnErrorExcept: [401, 403, 422],
      maxStale: const Duration(days: 7),
      priority: CachePriority.normal,
      cipher: null,
      keyBuilder: CacheOptions.defaultCacheKeyBuilder,
      allowPostMethod: false,
    );
    BaseOptions options = BaseOptions(
      baseUrl: AppStrings.baseUrl,
      connectTimeout: _timeOut,
      receiveTimeout: _timeOut,
    );
    final Dio dio = Dio(options)
      ..interceptors.addAll(
        [
          LogInterceptor(
            error: true,
            responseBody: true,
            requestBody: true,
            requestHeader: true,
            responseHeader: true,
            request: true,
          ),
          DioCacheInterceptor(options: cacheOptions),
        ],
      );
    return dio;
  }
}
