import 'package:cogninue/core/data_sources/children_local_data_source.dart';
import 'package:cogninue/core/data_sources/logged_in_child_local_data_source.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/features/parent/children/data/child_remote_data_source.dart';
import 'package:cogninue/features/parent/children/data/models/child_data_request_body.dart';

import '../../../../../core/models/child_model.dart';
import '../../../../home/data/models/child_entity.dart';

abstract class ChildRepository {
  Future<ApiResult<void>> addChild(ChildDataRequestBody requestBody);
  Future<ApiResult<ChildModel>> showChild(String childId);
  Future<ApiResult<ChildModel>> editChild(
      String childId, ChildDataRequestBody requestBody);
  Future<ApiResult<void>> deleteChild(String childId);
}

class ChildRepositoryImpl implements ChildRepository {
  final ChildRemoteDataSource childRemoteDataSource;
  final ChildrenLocalDataSource childrenLocalDataSource;
  final LoggedInChildLocalDataSource loggedInChildLocalDataSource;
  ChildRepositoryImpl({
    required this.childRemoteDataSource,
    required this.childrenLocalDataSource,
    required this.loggedInChildLocalDataSource,
  });
  @override
  Future<ApiResult<void>> addChild(ChildDataRequestBody requestBody) {
    try {
      return childRemoteDataSource.addChild(requestBody);
    } catch (e) {
      return Future.error(e);
    }
  }

  @override
  Future<ApiResult<void>> deleteChild(String childId) async {
    final result = await childRemoteDataSource.deleteChild(childId);
    result.when(
      success: (_) async {
        final existingChildren =
            await childrenLocalDataSource.fetchChildrenList();
        final childToDelete = existingChildren.firstWhere(
          (child) => child.id.toString() == childId,
          orElse: () => ChildEntity(
            id: int.tryParse(childId),
            name: '',
            bio: '',
            age: 0,
            image: '',
            type: '',
            typeLocaled: '',
            lastActivityAt: '',
            createdAt: '',
            createdAtFormatted: '',
          ),
        );
        if (childToDelete.id != null) {
          await childrenLocalDataSource.deleteChild(childToDelete);
        }
      },
      failure: (error) {
        // Handle failure
      },
    );
    return result;
  }

  @override
  Future<ApiResult<ChildModel>> editChild(
      String childId, ChildDataRequestBody requestBody) async {
    final result = await childRemoteDataSource.editChild(childId, requestBody);
    result.when(
      success: (childModel) async {
        if (childModel.id != null) {
          final childEntity = ChildEntity(
              id: childModel.id,
              name: childModel.name,
              bio: childModel.bio,
              age: childModel.age,
              image: childModel.image,
              type: childModel.type,
              typeLocaled: childModel.typeLocaled,
              lastActivityAt: childModel.lastActivityAt,
              createdAt: childModel.createdAt,
              createdAtFormatted: childModel.createdAtFormatted);
          await childrenLocalDataSource.updateChild(childEntity);
        }
      },
      failure: (error) {
        // Handle failure
      },
    );
    return result;
  }

  @override
  Future<ApiResult<ChildModel>> showChild(String childId) {
    return childRemoteDataSource.showChild(childId);
  }
}
