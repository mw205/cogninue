import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_strings.dart';

class LocalStorageHelper {
  static late FlutterSecureStorage _storage;

  static Future<void> initLocalStorage() async {
    print("init local storage");
    _storage = const FlutterSecureStorage();
    await Hive.initFlutter();
    await Hive.openBox(AppStrings.kSettingsBox);
  }

  static void saveDataSecurely(String key, String value) {
    _storage.write(key: key, value: value);
  }

  static void deleteDataSecurely(String key) {
    _storage.delete(key: key);
  }

  static Future<String?> readDataSecurely(String key) async {
    return await _storage.read(key: key);
  }

  static getData({required String boxName, required String key}) {
    return Hive.box(boxName).get(key);
  }

  static saveData(
      {required String boxName, required String key, required value}) {
    Hive.box(boxName).put(key, value);
  }

  static deleteData({required String boxName, required String key}) {
    Hive.box(boxName).delete(key);
  }

  static getAllData({required String boxName}) {
    return Hive.box(boxName).toMap();
  }
}
