import 'dart:developer';

import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:dio/dio.dart';

import 'auth_token_type.dart';

class AuthInterceptor extends Interceptor {
  @override

  ///
  /// Adds the appropriate authentication token to the request headers based
  /// on the [AuthTokenType] provided in the [RequestOptions.extra] map.
  ///
  /// If a token is not found, a [DioException] is thrown with a
  /// [DioExceptionType.cancel] type, and the request is not sent.
  ///
  /// The [AuthTokenType] can be one of the following:
  ///
  /// * [AuthTokenType.none]: No authentication token is added.
  /// * [AuthTokenType.parent]: The parent authentication token is added.
  /// * [AuthTokenType.child]: The child authentication token is added.
  ///
  /// The token is read from the local storage using [LocalStorageHelper].
  ///
  /// If the token is not found, a message is logged to the console to
  /// indicate which type of token was missing.
  ///
  ///
  ///
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final authType = options.extra["authTypeExtraKey"] as AuthTokenType? ??
        AuthTokenType.none;
    String? token;
    String tokenTypeName = "None (Public)";
    switch (authType) {
      case AuthTokenType.parent:
        tokenTypeName = "Parent";
        token = await LocalStorageHelper.readParentToken();
        break;
      case AuthTokenType.child:
        tokenTypeName = "Child";
        token = await LocalStorageHelper.readChildToken();
        break;
      case AuthTokenType.none:
        break;
    }
    if (authType != AuthTokenType.none) {
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
        log('[AuthInterceptor] $tokenTypeName token added.');
      } else {
        log('[AuthInterceptor] ERROR: $tokenTypeName token MISSING for ${options.path}');
        handler.reject(
          DioException(
            requestOptions: options,
            message:
                'Required $tokenTypeName authentication token was not found.',
            type: DioExceptionType.cancel,
          ),
          true,
        );
        return;
      }
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      final authType =
          err.requestOptions.extra["authTypeExtraKey"] as AuthTokenType? ??
              AuthTokenType.none;
      log('[AuthInterceptor] 401 Unauthorized for ${err.requestOptions.path} (Token Type: ${authType.name})');
    }
    super.onError(err, handler);
  }
}
