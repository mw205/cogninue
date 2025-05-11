import 'package:cogninue/core/network/api_result.dart';
import 'package:dio/dio.dart';

import 'api_error_handler.dart';

class ApiCallHandler {
  static Future<ApiResult<T>> apiCall<T>({
    required Future<Response> Function() call,
    required T Function(Response response) parser,
  }) async {
    late Response response;
    try {
      response = await call();

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return ApiResult.success(parser(response));
      } else {
        return ApiResult.failure(
          ApiErrorHandler(
            message: response.data["message"] ?? "",
            statusCode: response.statusCode!,
          ),
        );
      }
    } on DioException catch (e) {
      return ApiResult.failure(ApiErrorHandler.fromDioException(e));
    } on Exception {
      return ApiResult.failure(
        ApiErrorHandler(statusCode: 500, message: "Internal server error !"),
      );
    }
  }

  Future<ApiResult<T>> apiCallWithoutParser<T>({
    required Future<Response> Function() call,
  }) async {
    late Response response;
    try {
      response = await call();

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return ApiResult.success(response.data);
      } else {
        return ApiResult.failure(
          ApiErrorHandler(
            message: response.statusMessage ?? "",
            statusCode: response.statusCode!,
          ),
        );
      }
    } on DioException catch (e) {
      return ApiResult.failure(ApiErrorHandler.fromDioException(e));
    } on Exception {
      return ApiResult.failure(
        ApiErrorHandler(statusCode: 500, message: "Internal server error !"),
      );
    }
  }
}
