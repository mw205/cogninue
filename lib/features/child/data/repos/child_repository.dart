import 'package:cogninue/core/data_sources/children_local_data_source.dart';
import 'package:cogninue/core/network/api_result.dart';
import 'package:cogninue/features/child/data/child_remote_data_source.dart';
import 'package:cogninue/features/child/data/models/child_data_request_body.dart';

import '../../../../core/models/child_model.dart';
import '../../../home/data/models/child_entity.dart';

abstract class ChildRepository {

  Future<ApiResult<void>> addChild(ChildDataRequestBody requestBody);
  Future<ApiResult<ChildModel>> showChild(String childId);
  Future<ApiResult<ChildModel>> editChild(
      String childId, ChildDataRequestBody requestBody);
  Future<ApiResult<void>> deleteChild(String childId);
}

class ChildRepositoryImpl implements ChildRepository {
  final ChildRemoteDataSource _childRemoteDataSource;
  final ChildrenLocalDataSource _childLocalDataSource;
  ChildRepositoryImpl(this._childRemoteDataSource, this._childLocalDataSource);
  @override
  Future<ApiResult<void>> addChild(ChildDataRequestBody requestBody) {
    try {
      return _childRemoteDataSource.addChild(requestBody);
    } catch (e) {
      return Future.error(e);
    }
  }

  @override
  Future<ApiResult<void>> deleteChild(String childId) async {
    final result = await _childRemoteDataSource.deleteChild(childId);
    result.when(
      success: (_) async {
        final existingChildren =
            await _childLocalDataSource.fetchChildrenList();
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
          await _childLocalDataSource.deleteChild(childToDelete);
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
    final result = await _childRemoteDataSource.editChild(childId, requestBody);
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
          await _childLocalDataSource.updateChild(childEntity);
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
    return _childRemoteDataSource.showChild(childId);
  }
}
