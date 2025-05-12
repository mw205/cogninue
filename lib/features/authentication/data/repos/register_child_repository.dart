import 'package:cogninue/core/models/child_model.dart';
import 'package:cogninue/core/network/api_result.dart';

import '../models/login_as_child_request_body.dart';

abstract class RegisterChildRepository {
  Future<ApiResult<ChildModel>> loginAsChild(LoginAsChildRequestBody requestBody);
}