import 'dart:io';

import 'package:cogninue/core/models/media_model.dart';
import 'package:cogninue/core/network/api_call_handler.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/core/network/dio_config.dart';
import 'package:dio/dio.dart';

import '../utils/constants/app_strings.dart';

class MediaService {
  final Dio _dio;
  MediaService(Dio dio) : _dio = dio;
  Future<ApiResult<MediaModel>> uploadMedia(File mediaFile) async {
    return ApiCallHandler.apiCall(
      call: () async {
        String fileName = mediaFile.path.split('/').last;

        final FormData formData = FormData.fromMap(
          {
            "file": await MultipartFile.fromFile(
              mediaFile.path,
              filename: fileName,
            )
          },
        );
        return _dio.post(
          "${AppStrings.kUploaderEndPoint}/${AppStrings.kMediaEndPoint}/${AppStrings.kUploadeEndPoint}",
          data: formData,
          options: DioConfig.parentOptions(),
        );
      },
      parser: (response) {
        return MediaModel.fromJson(response.data);
      },
    );
  }
}
