import 'package:cogninue/core/service/profile_service.dart';

import '../models/parent_model.dart';
import '../models/update_profile_request_body.dart';
import '../network/api_result.dart';

abstract class ProfileRepository {
  Future<ApiResult<ParentModel>> updateProfile(
      UpdateProfileRequestBody requestBody);
  Future<ApiResult<ParentModel>> showProfile();
  Future<ApiResult<void>> deleteAccount();
}

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileService _profileService;
  ProfileRepositoryImpl({
    required ProfileService profileService,
  }) : _profileService = profileService;
  @override
  Future<ApiResult<ParentModel>> showProfile() => _profileService.showProfile();

  @override
  Future<ApiResult<void>> deleteAccount() {
    return _profileService.deleteAccount();
  }

  @override
  Future<ApiResult<ParentModel>> updateProfile(
          UpdateProfileRequestBody requestBody) =>
      _profileService.updateProfile(requestBody);
}
