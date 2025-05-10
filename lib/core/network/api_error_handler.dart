import 'dart:io';

import 'package:cogninue/core/network/errors_map.dart';
import 'package:dio/dio.dart';

class ApiErrorHandler {
  final int statusCode;
  final String message;
  final ErrorsMap? errors;

  ApiErrorHandler(
      {required this.statusCode, required this.message, this.errors});

  factory ApiErrorHandler.fromDioException(DioException e) {
    if (e.response == null) {
      return ApiErrorHandler(
        message: 'No Response from Server',
        statusCode: 500,
      );
    } else {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          return ApiErrorHandler(
            message: 'Connection Timeout',
            statusCode: e.response!.statusCode!,
          );
        case DioExceptionType.sendTimeout:
          return ApiErrorHandler(
            message: 'Send Timeout',
            statusCode: e.response!.statusCode!,
          );
        case DioExceptionType.receiveTimeout:
          return ApiErrorHandler(
            message: 'Receive Timeout',
            statusCode: e.response!.statusCode!,
          );
        case DioExceptionType.badCertificate:
          return ApiErrorHandler(
            message: 'Bad Cirtificate',
            statusCode: e.response!.statusCode!,
          );
        case DioExceptionType.badResponse:
          return ApiErrorHandler(
            message: 'Bad Response',
            statusCode: e.response!.statusCode!,
          );
        case DioExceptionType.cancel:
          return ApiErrorHandler(
            message: 'Request Canceled',
            statusCode: e.response!.statusCode!,
          );
        case DioExceptionType.connectionError:
          return ApiErrorHandler(
            message: 'Connection Error',
            statusCode: 599,
          );
        case DioExceptionType.unknown:
          if (e.error is SocketException) {
            return ApiErrorHandler(
              message: 'No Internet Connection',
              statusCode: e.response!.statusCode!,
            );
          }
          return ApiErrorHandler(
            message: 'Connection Error',
            statusCode: e.response!.statusCode!,
          );
      }
    }
  }
}
