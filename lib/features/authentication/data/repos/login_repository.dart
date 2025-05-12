import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/core/network/api_result.dart';

import '../models/login_as_parent_request_body.dart';

abstract class LoginRepository {
  Future<ApiResult<ParentModel>> loginAsParent(
    LoginAsParentRequestBody requestBody,
  );
  Future<ApiResult<ParentModel>> verifyCode(String code);
  Future<ApiResult<String>> resendCode();
}
