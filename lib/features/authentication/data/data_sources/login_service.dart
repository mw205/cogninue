// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cogninue/core/data_sources/parent_local_data_sources.dart';
import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/core/network/api_call_handler.dart';
import 'package:cogninue/core/utils/constants/app_strings.dart';
import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:cogninue/features/authentication/data/models/login_as_parent_request_body.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/api_result.dart';

class LoginService {
  final Dio _dio;
  final ParentLocalDataSource _localdataSource;

  LoginService({required Dio dio, required ParentLocalDataSource dataSource})
      : _dio = dio,
        _localdataSource = dataSource;

  Future<ApiResult<ParentModel>> loginAsParent(
      LoginAsParentRequestBody requestBody) async {
    return ApiCallHandler.apiCall<ParentModel>(
      call: () => _dio.post(
        "${AppStrings.kParentEndPoint}/${AppStrings.kLoginEndPoint}",
        data: requestBody.toJson(),
      ),
      parser: (response) {
        ParentModel parentModel = ParentModel.fromJson(response.data["data"]);
        _localdataSource.cacheParent(parentModel);
        LocalStorageHelper.writeParentToken(response.data["token"]);
        return parentModel;
      },
    );
  }
}
