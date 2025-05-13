import 'dart:io';

import 'package:cogninue/core/models/media_model.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/core/service/media_service.dart';

abstract class MediaRepository {
  Future<ApiResult<MediaModel>> uploadMedia(File mediaFile);
}

class MediaRepositoryImpl implements MediaRepository {
  final MediaService _mediaService;

  MediaRepositoryImpl(this._mediaService);
  @override
  Future<ApiResult<MediaModel>> uploadMedia(File mediaFile) {
    return _mediaService.uploadMedia(mediaFile);
  }
}
