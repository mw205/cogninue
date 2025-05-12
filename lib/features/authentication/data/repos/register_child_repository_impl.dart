import 'package:cogninue/core/models/child_model.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/features/authentication/data/models/login_as_child_request_body.dart';

import '../data_sources/login_as_child_service.dart';
import 'register_child_repository.dart';

class RegisterChildRepositoryImpl implements RegisterChildRepository {
  LoginAsChildService loginAsChildService;
  RegisterChildRepositoryImpl(this.loginAsChildService);
  @override
  Future<ApiResult<ChildModel>> loginAsChild(
      LoginAsChildRequestBody requestBody) {
    return loginAsChildService.loginAsChild(requestBody);
  }
}
