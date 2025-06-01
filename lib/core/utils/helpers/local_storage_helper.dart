import 'package:cogninue/core/models/child_model.dart';
import 'package:cogninue/features/home/data/models/child_entity.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../models/parent_model.dart';
import '../constants/app_strings.dart';

class LocalStorageHelper {
  static late FlutterSecureStorage _storage;

  static Future<void> initLocalStorage() async {
    _storage = const FlutterSecureStorage();
    await Hive.initFlutter();
    Hive.registerAdapter(ParentModelAdapter());
    Hive.registerAdapter(ChildEntityAdapter());
    Hive.registerAdapter(ChildModelAdapter());
    if (!Hive.isBoxOpen(AppStrings.kSettingsBox)) {
      await Hive.openBox(AppStrings.kSettingsBox);
    }

    await Hive.openBox<ChildModel>(AppStrings.kLoggedInChildBox);
    await Hive.openBox<ParentModel>(AppStrings.kParentBox);
    await Hive.openBox<ChildEntity>(AppStrings.kChildrenBox);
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

  static deleteData<T>({required String boxName, required String key}) {
    Hive.box<T>(boxName).delete(key);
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

  static void writeChildrenList(List<ChildEntity> childrenList) {
    for (var child in childrenList) {
      Hive.box<ChildEntity>(AppStrings.kChildrenBox).put(child.id, child);
    }
  }

  static List<ChildEntity> readChildrenList() {
    return Hive.box<ChildEntity>(AppStrings.kChildrenBox).values.toList();
  }

  static void saveChild(ChildEntity child) {
    Hive.box<ChildEntity>(AppStrings.kChildrenBox).add(child);
  }

  static void deleteChildrenList() {
    for (var child in Hive.box<ChildEntity>(AppStrings.kChildrenBox).values) {
      Hive.box<ChildEntity>(AppStrings.kChildrenBox).delete(child.id);
    }
  }
}
