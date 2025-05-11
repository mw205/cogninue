import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocalStorageHelper {
  static final _storage = const FlutterSecureStorage();
  static void saveDataSecurely(String key, String value) {
    _storage.write(key: key, value: value);
  }

  static void deleteDataSecurely(String key) {
    _storage.delete(key: key);
  }

  static Future<String?> readDataSecurely(String key) async {
    return await _storage.read(key: key);
  }
}
