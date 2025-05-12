import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';

import 'constants/app_strings.dart';

class UserSettings {
  static bool userAlreadySetLocale() {
    return LocalStorageHelper.getData(
            boxName: AppStrings.kSettingsBox, key: AppStrings.kLanguageKey) !=
        null;
  }
}
