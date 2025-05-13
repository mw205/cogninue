import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/core/network/api_call_handler.dart';
import 'package:cogninue/core/network/dio_config.dart';
import 'package:cogninue/core/utils/constants/app_strings.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/utils/helpers/local_storage_helper.dart';

class VerifyCodeService {
  VerifyCodeService(this.dio);
  final Dio dio;

  Future<ApiResult<ParentModel>> verifyCode(String code) async {
    return ApiCallHandler.apiCall<ParentModel>(
      call: () => dio.post(
        "${AppStrings.kVerficationEndPoint}/${AppStrings.kVerifyEndPoint}",
        data: {"code": code},
        options: DioConfig.parentOptions(),
      ),
      parser: (response) {
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          LocalStorageHelper.saveDataSecurely(
            AppStrings.kUserVerifiedKey,
            "true",
          );
        } else {
          LocalStorageHelper.saveDataSecurely(
            AppStrings.kUserVerifiedKey,
            "false",
          );
        }
        return ParentModel.fromJson(response.data["data"]);
      },
    );
  }

  Future<ApiResult<String>> resendCode() async {
    return ApiCallHandler.apiCall<String>(
      call: () => dio.post(
        "${AppStrings.kVerficationEndPoint}/${AppStrings.kVerifyEndPoint}",
        options: DioConfig.parentOptions(),
      ),
      parser: (response) {
        return response.data["message"];
      },
    );
  }
}
