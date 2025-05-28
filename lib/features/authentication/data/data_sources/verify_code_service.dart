import 'package:cogninue/core/models/parent_model.dart';
import 'package:cogninue/core/network/api_call_handler.dart';
import 'package:cogninue/core/utils/constants/app_strings.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/network/dio_config.dart';
import '../../../../core/utils/helpers/local_storage_helper.dart';

class VerifyCodeService {
  VerifyCodeService(this.dio);
  final Dio dio;

  Future<ApiResult<ParentModel>> verifyCode(String code) async {
    //     return ApiCallHandler.apiCall<ParentModel>(
    //   call: () => dio.post(
    //     "${AppStrings.kVerficationEndPoint}/${AppStrings.kVerifyEndPoint}",
    //     data: {"code": code},
    //     options: DioConfig.parentOptions(),
    //   ),
    //   parser: (response) {
    //     // if (response.statusCode! >= 200 && response.statusCode! < 300) {
    //     //   LocalStorageHelper.saveDataSecurely(
    //     //     AppStrings.kUserVerifiedKey,
    //     //     "true",
    //     //   );
    //     // } else {
    //     //   LocalStorageHelper.saveDataSecurely(
    //     //     AppStrings.kUserVerifiedKey,
    //     //     "false",
    //     //   );
    //     // }
    //     return ParentModel.fromJson(response.data["data"]);
    //   },
    // );
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    // Hardcoded JSON data
    final Map<String, dynamic> mockResponseData = {
      "data": {
        "id": 1,
        "name": "Cognineu User",
        "email": "parent@demo.com",
        "email_verified_at": "2025-05-02T15:03:01.000000Z",
        "gender": null,
        "gender_localed": "users.gender.",
        "birthdate": null,
        "unread_notifications_count": 0,
        "image":
            "https://www.gravatar.com/avatar/8d638154f87ccd5ce0429abdb3e862e7?d=mm",
        "type": "parent",
        "type_localed": "users.types.parent",
        "completed_profile": false,
        "last_activity_at": null,
        "created_at": "2025-05-02 14:59",
        "created_at_formatted": "3 minutes ago"
      }
    };

    ParentModel parentModel = ParentModel.fromJson(mockResponseData["data"]);
    // Save verification status securely
    LocalStorageHelper.saveDataSecurely(AppStrings.kUserVerifiedKey, "true");
    return ApiResult.success(parentModel);
  }

  Future<ApiResult<String>> resendCode() async {
    return ApiCallHandler.apiCall<String>(
      call: () => dio.post(
        "${AppStrings.kVerficationEndPoint}/${AppStrings.kVerifyEndPoint}",
        options: DioConfig.parentOptions(),
      ),
      parser: (response) {
        return response.data["message"];
      },
    );
  }
}
