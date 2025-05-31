import 'package:cogninue/core/models/child_model.dart';
import 'package:cogninue/core/network/api_call_handler.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/core/network/dio_config.dart';
import 'package:cogninue/core/utils/constants/app_strings.dart';
import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:cogninue/features/home/data/models/child_entity.dart';
import 'package:dio/dio.dart';

class ChildrenListRemoteDataSource {
  final Dio _dio;
  ChildrenListRemoteDataSource(this._dio);

  Future<ApiResult<List<ChildEntity>>> fetchChildrenList(int page) {
    return ApiCallHandler.apiCall(
      call: () => _dio.get(
        AppStrings.kChildrenEndPoint,
        queryParameters: {'page': page},
        options: DioConfig.parentOptions(),
      ),
      parser: (response) {
        List<ChildEntity> childrenList = [];
        for (var childData in response.data["data"]) {
          ChildModel child = ChildModel.fromJson(childData);
          childrenList.add(child);
        }
        LocalStorageHelper.writeChildrenList(childrenList);
        return childrenList;
      },
    );
  }
}
