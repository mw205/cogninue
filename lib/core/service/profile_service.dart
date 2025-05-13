import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/core/network/api_call_handler.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/core/network/dio_config.dart';
import 'package:dio/dio.dart';

import '../models/update_profile_request_body.dart';
import '../utils/constants/app_strings.dart';

class ProfileService {
  final Dio _dio;
  ProfileService(this._dio);
  Future<ApiResult<ParentModel>> updateProfile(
      UpdateProfileRequestBody requestBody) async {
    return ApiCallHandler.apiCall(
      call: () {
        return _dio.post(AppStrings.kProfileEndPoint,
            data: requestBody.toJson(), options: DioConfig.parentOptions());
      },
      parser: (response) {
        return ParentModel.fromJson(response.data);
      },
    );
  }

  Future<ApiResult<ParentModel>> showProfile() async {
    return ApiCallHandler.apiCall(
      call: () {
        return _dio.get(
          AppStrings.kProfileEndPoint,
          options: DioConfig.parentOptions(),
        );
      },
      parser: (response) {
        return ParentModel.fromJson(response.data);
      },
    );
  }

  Future<ApiResult<void>> deleteAccount() async {
    return ApiCallHandler.apiCall(
      call: () {
        return _dio.delete(
            "${AppStrings.kProfileEndPoint}/${AppStrings.kDeleteEndPoint}/${AppStrings.kPermanentEndPoint}",
            options: DioConfig.parentOptions());
      },
      parser: (response) {},
    );
  }
}
