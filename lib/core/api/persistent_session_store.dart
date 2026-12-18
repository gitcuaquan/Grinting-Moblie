import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'session_store.dart';

/// Kho khoá–giá trị mà [PersistentSessionStore] ghi vào. Tách ra để test không cần thiết bị.
abstract class SessionBackend {
  Future<Map<String, String>> readAll();

  /// `value == null` nghĩa là xoá khoá.
  Future<void> write(String key, String? value);
}

/// Keychain (iOS) / Keystore (Android) — token là bí mật, không để ở prefs thường.
class SecureSessionBackend implements SessionBackend {
  SecureSessionBackend([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<Map<String, String>> readAll() => _storage.readAll();

  @override
  Future<void> write(String key, String? value) => value == null
      ? _storage.delete(key: key)
      : _storage.write(key: key, value: value);
}

/// Phiên đăng nhập lưu bền: đọc một lần lúc mở app ([load]), sau đó giữ trong bộ nhớ cho
/// [ApiClient] đọc đồng bộ, mỗi lần đổi thì ghi xuống [SessionBackend] theo đúng thứ tự.
class PersistentSessionStore implements SessionStore {
  PersistentSessionStore._(this._backend, Map<String, String> saved)
    : _accessToken = saved[_kToken],
      _workshopId = saved[_kWorkshopId],
      _workshopCode = saved[_kWorkshopCode];

  static const _kToken = 'session.accessToken';
  static const _kWorkshopId = 'session.workshopId';
  static const _kWorkshopCode = 'session.workshopCode';

  /// Đọc phiên đã lưu. Kho hỏng/không đọc được thì coi như chưa đăng nhập.
  static Future<PersistentSessionStore> load(SessionBackend backend) async {
    Map<String, String> saved;
    try {
      saved = await backend.readAll();
    } catch (_) {
      saved = const {};
    }
    return PersistentSessionStore._(backend, saved);
  }

  final SessionBackend _backend;
  String? _accessToken;
  String? _workshopId;
  String? _workshopCode;

  /// Chuỗi các lần ghi: lần sau chỉ chạy khi lần trước xong, để lệnh cũ không ghi đè lệnh mới.
  Future<void> _writes = Future.value();

  /// Chờ mọi lần ghi đang treo xong.
  Future<void> flush() => _writes;

  /// Đã có token và xưởng — mở app vào thẳng màn chính được.
  bool get hasSession => _accessToken != null && _workshopCode != null;

  void _persist(String key, String? value) {
    _writes = _writes
        .then((_) => _backend.write(key, value))
        // Lỗi ghi không được làm hỏng chuỗi; phiên trong bộ nhớ vẫn đúng cho lần chạy này.
        .catchError((_) {});
  }

  @override
  String? get accessToken => _accessToken;

  @override
  set accessToken(String? value) {
    _accessToken = value;
    _persist(_kToken, value);
  }

  @override
  String? get workshopId => _workshopId;

  @override
  String? get workshopCode => _workshopCode;

  @override
  void setWorkshop({required String? id, required String? code}) {
    _workshopId = id;
    _workshopCode = code;
    _persist(_kWorkshopId, id);
    _persist(_kWorkshopCode, code);
  }

  @override
  void clear() {
    accessToken = null;
    setWorkshop(id: null, code: null);
  }
}
