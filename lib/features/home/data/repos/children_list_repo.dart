import 'package:cogninue/core/network/api_error_handler.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/features/home/data/models/child_entity.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../core/data_sources/children_local_data_source.dart';
import '../data_sources/children_list_remote_data_source.dart';

abstract class ChildrenListRepo {
  Future<ApiResult<List<ChildEntity>>> getChildrenList(int page);
}

class ChildrenListRepoImpl extends ChildrenListRepo {
  ChildrenListRemoteDataSource remoteDataSource;
  ChildrenLocalDataSource localDataSource;

  ChildrenListRepoImpl(this.remoteDataSource, this.localDataSource);

  @override
  Future<ApiResult<List<ChildEntity>>> getChildrenList(int page) async {
    final bool isConnected =
        await InternetConnectionChecker.instance.hasConnection;

    if (isConnected) {
      return remoteDataSource.fetchChildrenList(page);
    } else {
      try {
        return ApiResult.success(await localDataSource.fetchChildrenList());
      } on HiveError catch (e) {
        return ApiResult.failure(
          ApiErrorHandler(statusCode: 599, message: e.message),
        );
      }
    }
  }
}
