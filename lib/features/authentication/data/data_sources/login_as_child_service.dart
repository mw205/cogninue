import 'package:cogninue/core/models/child_model.dart';
import 'package:cogninue/core/network/api_call_handler.dart';
import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:cogninue/features/authentication/data/models/login_as_child_request_body.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/utils/constants/app_strings.dart';

class LoginAsChildService {
  Dio dio;
  LoginAsChildService(this.dio);
  Future<ApiResult<ChildModel>> loginAsChild(
    LoginAsChildRequestBody requestBody,
  ) async {
    return ApiCallHandler.apiCall(
      call: () => dio.post(
        '${AppStrings.kChildEndPoint}/${AppStrings.kLoginEndPoint}',
        data: requestBody.toJson(),
      ),
      parser: (response) {
        LocalStorageHelper.saveDataSecurely(
            AppStrings.kChildTokenKey, response.data["token"]);

        return ChildModel.fromJson(response.data["data"]);
      },
    );
  }
}
