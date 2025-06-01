import 'package:cogninue/core/data_sources/logged_in_child_local_data_source.dart';
import 'package:cogninue/core/models/child_model.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/features/authentication/data/models/login_as_child_request_body.dart';

import '../data_sources/login_as_child_service.dart';
import 'register_child_repository.dart';

class RegisterChildRepositoryImpl implements RegisterChildRepository {
  LoginAsChildService loginAsChildService;
  RegisterChildRepositoryImpl(
      this.loginAsChildService, this.loggedInChildLocalDataSource);

  LoggedInChildLocalDataSource loggedInChildLocalDataSource;
  @override
  Future<ApiResult<ChildModel>> loginAsChild(
      LoginAsChildRequestBody requestBody) {
    return loginAsChildService.loginAsChild(requestBody).then(
      (value) {
        return value.when(
          success: (child) {
            // Cache the logged-in child data and if it is already cached then it will be update
            loggedInChildLocalDataSource.cacheLoggedInChildData(child);
            return ApiResult.success(child);
          },
          failure: (failure) {
            return ApiResult.failure(failure);
          },
        );
      },
    );
  }
}
