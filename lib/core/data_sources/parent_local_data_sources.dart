import 'package:cogninue/core/utils/constants/app_strings.dart';
import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';

import '../models/parent_model.dart';

abstract class ParentLocalDataSource {
  Future<void> cacheParent(ParentModel parent);
  Future<ParentModel?> getCachedParent();
  Future<void> clearCache();
}

class ParentLocalDataSourceImpl implements ParentLocalDataSource {
  @override
  Future<void> cacheParent(ParentModel parent) async {
    LocalStorageHelper.saveData<ParentModel>(
      boxName: AppStrings.kParentBox,
      key: AppStrings.kParentDataKey,
      value: parent,
    );
  }

  @override
  Future<void> clearCache() async {
    LocalStorageHelper.deleteData(
      boxName: AppStrings.kParentBox,
      key: AppStrings.kParentDataKey,
    );
  }

  @override
  Future<ParentModel?> getCachedParent() async {
    return LocalStorageHelper.getData<ParentModel>(
      boxName: AppStrings.kParentBox,
      key: AppStrings.kParentDataKey,
    );
  }
}
