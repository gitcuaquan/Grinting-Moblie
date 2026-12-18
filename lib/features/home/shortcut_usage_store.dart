import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:material_ui/material_ui.dart';

import 'home_shortcuts.dart';

/// Đếm số lần bấm từng lối tắt, lưu trên máy để khối "Hay dùng" tự xếp theo thói quen.
/// Đọc một lần (lười) rồi giữ trong bộ nhớ; mỗi lần bấm ghi lại cả bảng (bảng nhỏ).
class ShortcutUsageStore extends ChangeNotifier {
  ShortcutUsageStore._();

  static final instance = ShortcutUsageStore._();

  static const _key = 'home.shortcutUsage';
  static const _storage = FlutterSecureStorage();

  final Map<HomeDestination, int> _counts = {};
  Future<void>? _loading;

  Map<HomeDestination, int> get counts => Map.unmodifiable(_counts);

  /// Đọc bảng đã lưu (chỉ lần đầu). Hỏng/không đọc được thì coi như chưa bấm gì.
  Future<void> load() => _loading ??= _read();

  Future<void> _read() async {
    try {
      final raw = await _storage.read(key: _key);
      if (raw == null) return;
      final map = jsonDecode(raw) as Map<String, dynamic>;
      for (final d in HomeDestination.values) {
        if (map[d.name] case final int n when n > 0) _counts[d] = n;
      }
      notifyListeners();
    } catch (_) {}
  }

  void record(HomeDestination d) {
    _counts[d] = (_counts[d] ?? 0) + 1;
    notifyListeners();
    final json = jsonEncode({
      for (final e in _counts.entries) e.key.name: e.value,
    });
    _storage.write(key: _key, value: json).catchError((_) {});
  }
}
