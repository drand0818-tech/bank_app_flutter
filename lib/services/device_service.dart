import 'dart:io';
import 'package:android_id/android_id.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

class DeviceService {
  static const String _deviceIdKey = 'user_device_unique_id';
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  static const AndroidId _androidIdPlugin = AndroidId();
  static const Uuid _uuid = Uuid();

  /// Returns a hardware-backed persistent unique device ID.
  /// Android: Returns the hardware-level ANDROID_ID.
  /// iOS: Returns a UUID stored in the Keychain (survives app erasure).
  static Future<String> getUniqueId() async {
    try {
      if (Platform.isAndroid) {
        String? androidId = await _androidIdPlugin.getId();
        return androidId ?? 'unknown_android_id_${DateTime.now().millisecondsSinceEpoch}';
      } else if (Platform.isIOS) {
        // 1. Check Keychain for existing ID
        String? savedId = await _secureStorage.read(key: _deviceIdKey);
        
        if (savedId != null && savedId.isNotEmpty) {
          return savedId;
        }
        
        // 2. Generate and store if new
        String newId = _uuid.v4();
        await _secureStorage.write(key: _deviceIdKey, value: newId);
        return newId;
      }
      
      return 'unsupported_platform_id';
    } catch (e) {
      return 'error_fetching_id_${DateTime.now().millisecondsSinceEpoch}';
    }
  }
}
