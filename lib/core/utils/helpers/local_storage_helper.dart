import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../models/parent_model.dart';
import '../constants/app_strings.dart';

class LocalStorageHelper {
  static late FlutterSecureStorage _storage;

  static Future<void> initLocalStorage() async {
    _storage = const FlutterSecureStorage();
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ParentModelAdapter());
    }

    if (!Hive.isBoxOpen(AppStrings.kSettingsBox)) {
      await Hive.openBox(AppStrings.kSettingsBox);
    }

    await Hive.openBox<ParentModel>(AppStrings.kParentBox);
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

  static T? getData<T>({required String boxName, required String key}) {
    return Hive.box<T>(boxName).get(key);
  }

  static saveData<T>(
      {required String boxName, required String key, required T value}) {
    Hive.box<T>(boxName).put(key, value);
  }

  static deleteData({required String boxName, required String key}) {
    Hive.box(boxName).delete(key);
  }

  static getAllData({required String boxName}) {
    return Hive.box(boxName).toMap();
  }

  /// Reads the parent token from local storage.
  ///
  /// Returns null if the token doesn't exist in local storage.
  static Future<String?> readParentToken() {
    return LocalStorageHelper.readDataSecurely(AppStrings.kParentTokenKey);
  }

  /// Writes the given [token] as the parent token to local storage.
  static void writeParentToken(String token) {
    LocalStorageHelper.saveDataSecurely(AppStrings.kParentTokenKey, token);
  }

  /// Reads the child token from local storage.
  ///
  /// Returns null if the token doesn't exist in local storage.
  static Future<String?> readChildToken() {
    return LocalStorageHelper.readDataSecurely(AppStrings.kChildTokenKey);
  }

  /// Writes the given [token] as the child token to local storage.
  static void writeChildToken(String token) {
    LocalStorageHelper.saveDataSecurely(AppStrings.kChildTokenKey, token);
  }

  /// Deletes both parent and child tokens from local storage.
  static void deleteAllTokens() {
    LocalStorageHelper.deleteDataSecurely(AppStrings.kParentTokenKey);
    LocalStorageHelper.deleteDataSecurely(AppStrings.kChildTokenKey);
  }
}
