import 'package:cogninue/core/data/parent_model.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/features/authentication/data/models/login_as_parent_request_body.dart';
import 'package:cogninue/features/authentication/data/repos/login_repository.dart';
import 'package:cogninue/features/authentication/data/service/login_service.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginService loginService;
  LoginRepositoryImpl({
    required this.loginService,
  });
  @override
  Future<ApiResult<ParentModel>> loginAsParent(
      LoginAsParentRequestBody requestBody) {
    return loginService.loginAsParent(requestBody);
  }
}
