import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/features/authentication/data/models/login_as_parent_request_body.dart';
import 'package:cogninue/features/authentication/data/repos/login_repository.dart';
import 'package:cogninue/features/authentication/data/data_sources/login_service.dart';
import 'package:cogninue/features/authentication/data/data_sources/verify_code_service.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginService loginService;
  final VerifyCodeService verifyCodeService;
  LoginRepositoryImpl(
      {required this.loginService, required this.verifyCodeService});
  @override
  Future<ApiResult<ParentModel>> loginAsParent(
      LoginAsParentRequestBody requestBody) {
    return loginService.loginAsParent(requestBody);
  }
  @override
  Future<ApiResult<ParentModel>> verifyCode(String code) {
    return verifyCodeService.verifyCode(code);
  }

  @override
  Future<ApiResult<String>> resendCode() {
    return verifyCodeService.resendCode();
  }
}
