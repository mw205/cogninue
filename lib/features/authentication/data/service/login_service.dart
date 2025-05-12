import 'package:cogninue/core/data/parent_model.dart';
import 'package:cogninue/core/network/api_call_handler.dart';
import 'package:cogninue/core/utils/constants/app_strings.dart';
import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:cogninue/features/authentication/data/models/login_as_parent_request_body.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/api_result.dart';

class LoginService {
  LoginService(this.dio);
  final Dio dio;

  Future<ApiResult<ParentModel>> loginAsParent(
      LoginAsParentRequestBody requestBody) async {
    return ApiCallHandler.apiCall<ParentModel>(
      call: () => dio.post(
        "${AppStrings.kParentEndPoint}/${AppStrings.kLoginEndPoint}",
        data: requestBody.toJson(),
      ),
      parser: (response) {
        LocalStorageHelper.saveDataSecurely(
          AppStrings.kParentTokenKey,
          response.data["token"],
        );
        return ParentModel.fromJson(response.data["data"]);
      },
    );
  }
}
