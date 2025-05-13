import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/features/authentication/data/data_sources/auth_service.dart';
import 'package:cogninue/features/authentication/data/data_sources/verify_code_service.dart';
import 'package:cogninue/features/authentication/data/models/login_as_parent_request_body.dart';
import 'package:cogninue/features/authentication/data/repos/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthService loginService;
  final VerifyCodeService verifyCodeService;
  AuthRepositoryImpl(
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
