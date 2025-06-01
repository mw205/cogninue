import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:cogninue/features/home/data/models/child_entity.dart';

abstract class ChildrenLocalDataSource {
  Future<List<ChildEntity>> fetchChildrenList();
  Future<void> deleteChildrenList();
  Future<void> addChild(ChildEntity child);
  Future<void> updateChild(ChildEntity child);
  Future<void> deleteChild(ChildEntity child);
  Future<void> saveChildrenList(List<ChildEntity> childrenList);

}

class ChildrenLocalDataSourceImpl implements ChildrenLocalDataSource {
  @override
  Future<List<ChildEntity>> fetchChildrenList() {
    List<ChildEntity> childrenList = [];
    childrenList = LocalStorageHelper.readChildrenList();
    return Future.value(childrenList);
  }

  @override
  Future<void> addChild(ChildEntity child) {
    LocalStorageHelper.saveChild(child);
    return Future.value();
  }

  @override
  Future<void> deleteChild(ChildEntity child) {
    List<ChildEntity> childrenList = LocalStorageHelper.readChildrenList();
    childrenList.remove(child);
    saveChildrenList(childrenList);
    return Future.value();
  }

  @override
  Future<void> deleteChildrenList() {
LocalStorageHelper.deleteChildrenList();
    return Future.value();
  }

  @override
  Future<void> updateChild(ChildEntity child) {
    List<ChildEntity> childrenList = LocalStorageHelper.readChildrenList();
    childrenList.where((element) => element.id == child.id).toList().first =
        child;
    saveChildrenList(childrenList);
    return Future.value();
  }

  @override
  Future<void> saveChildrenList(List<ChildEntity> childrenList) {
    LocalStorageHelper.writeChildrenList(childrenList);
    return Future.value();
  }
}
