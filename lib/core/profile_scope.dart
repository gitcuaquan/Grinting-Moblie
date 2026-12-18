import 'package:material_ui/material_ui.dart';

import '../data/models/auth.dart';

/// Hồ sơ người dùng hiện tại (tên, quyền, xưởng) cho cây widget bên dưới khung chính.
///
/// Khung chính tải `getMe()` rồi đặt vào [notifier]; `null` khi chưa tải xong hoặc lỗi.
/// ⚠️ Sheet/dialog là route riêng, không nằm dưới scope này: đọc quyền **trước** khi mở rồi
/// truyền vào.
class ProfileScope extends InheritedNotifier<ValueNotifier<MeData?>> {
  const ProfileScope({
    super.key,
    required ValueNotifier<MeData?> super.notifier,
    required super.child,
  });

  /// Hồ sơ hiện tại; widget gọi sẽ dựng lại khi hồ sơ đổi.
  static MeData? meOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<ProfileScope>()
      ?.notifier
      ?.value;
}
