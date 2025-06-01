import 'package:cogninue/core/models/child_model.dart'; // Assuming ChildModel is suitable for logged-in child
import 'package:cogninue/core/utils/constants/app_strings.dart'; // For box/key names
import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';

abstract class LoggedInChildLocalDataSource {
  cacheLoggedInChildData(ChildModel childData);
  ChildModel? getCachedLoggedInChildData();
  Future<void> clearCachedLoggedInChildData();

  Future<String?> getToken();
}

class LoggedInChildLocalDataSourceImpl implements LoggedInChildLocalDataSource {
  @override
  cacheLoggedInChildData(ChildModel childData) {
    return LocalStorageHelper.saveData<ChildModel>(
      boxName: AppStrings.kLoggedInChildBox,
      key: AppStrings.kLoggedInChildKey,
      value: childData,
    );
  }

  @override
  Future<void> clearCachedLoggedInChildData() {
    return LocalStorageHelper.deleteData<ChildModel>(
      boxName: AppStrings.kLoggedInChildBox,
      key: AppStrings.kLoggedInChildKey,
    );
  }

  @override
  ChildModel? getCachedLoggedInChildData() {
    return LocalStorageHelper.getData<ChildModel>(
      boxName: AppStrings.kLoggedInChildBox,
      key: AppStrings.kLoggedInChildKey,
    );
  }

  @override
  Future<String?> getToken() {
    return LocalStorageHelper.readChildToken();
  }
}
