import 'package:cogninue/core/network/api_call_handler.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/core/network/dio_config.dart';
import 'package:cogninue/core/utils/constants/app_strings.dart';
import 'package:dio/dio.dart';

import '../../../../core/models/child_model.dart';
import 'models/child_data_request_body.dart';

class ChildRemoteDataSource {
  final Dio _dio;

  ChildRemoteDataSource(this._dio);

  /// Adds a child to the list of children of the logged-in user.
  ///
  /// [requestBody] is the request body of the POST request, which includes the
  /// details of the child to be added.
  ///
  /// Returns a [ApiResult] with a value of `void`, indicating whether the
  /// operation succeeded or failed.
  Future<ApiResult<void>> addChild(ChildDataRequestBody requestBody) {
    return ApiCallHandler.apiCall<ChildModel>(
      call: () {
        return _dio.post(
          AppStrings.kChildrenEndPoint,
          data: requestBody.toJson,
          options: DioConfig.parentOptions()
            ..contentType = Headers.multipartFormDataContentType,
        );
      },
      parser: (response) {
        return ChildModel.fromJson(response.data["data"]);
      },
    );
  }

  /// Fetches details for a specific child.
  Future<ApiResult<ChildModel>> showChild(String childId) {
    return ApiCallHandler.apiCall<ChildModel>(
      call: () => _dio.get('${AppStrings.kChildrenEndPoint}/$childId',
          options: Options(
            headers: {
              Headers.acceptHeader: Headers.jsonContentType,
              "Authorization":
                  "Bearer 1|wDQEK3NNFG9WKVEdNm5JDzqk8vCYMlkmVhVTWhDG1f782e76"
            },
          )
          // options: DioConfig.parentOptions(),
          ),
      parser: (response) {
        return ChildModel.fromJson(response.data["data"]);
      },
    );
  }

  /// Edits details for a specific child.
  Future<ApiResult<ChildModel>> editChild(
      String childId, ChildDataRequestBody requestBody) {
    FormData formData = FormData.fromMap({...requestBody.toJson()});

    // Clean up null values from formData if AddChildRequestBody can have them

    formData.fields.removeWhere((entry) =>
        (entry.key == 'name' && requestBody.name.isEmpty) ||
        (entry.key == 'username' &&
            (requestBody.username == null ||
                requestBody.username?.isEmpty == true)) ||
        (entry.key == 'password' && requestBody.password.isEmpty) ||
        (entry.key == 'password_confirmation' &&
            requestBody.passwordConfirmation.isEmpty) ||
        (entry.key == 'gender' && (requestBody.gender.isEmpty)) ||
        (entry.key == 'birthdate' && requestBody.birthdate.isEmpty ||
            requestBody.birthdate.isEmpty) ||
        (entry.key == 'device_serial_number' &&
            (requestBody.deviceSerialNumber?.isEmpty ?? false)) ||
        (entry.key == 'bio' && requestBody.bio == null) ||
        (entry.key == 'avatar' && requestBody.avatar == null));
    return ApiCallHandler.apiCall<ChildModel>(
      call: () => _dio.put(
        '${AppStrings.kChildrenEndPoint}/$childId',
        data: formData,
        options: DioConfig.parentOptions(),
        // options: Options(
        //   headers: {
        //     Headers.acceptHeader: Headers.jsonContentType,
        //     "Authorization":
        //         "Bearer 1|wDQEK3NNFG9WKVEdNm5JDzqk8vCYMlkmVhVTWhDG1f782e76"
        //   },
        //  ),
      ),
      parser: (response) {
        return ChildModel.fromJson(response.data["data"]);
      },
    );
  }

  /// Deletes a specific child.
  Future<ApiResult<void>> deleteChild(String childId) {
    return ApiCallHandler.apiCall<void>(
      call: () => _dio.delete(
        '${AppStrings.kChildrenEndPoint}/$childId',
        options: DioConfig.parentOptions(),
      ),
      parser: (response) {},
    );
  }
}
