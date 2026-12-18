import 'package:material_ui/material_ui.dart';

import '../data/services/services.dart';

/// Đưa bộ [Services] dùng chung xuống cây widget (tương ứng `useServices()` bên web).
class AppScope extends InheritedWidget {
  const AppScope({super.key, required this.services, required super.child});

  final Services services;

  static Services servicesOf(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'Không tìm thấy AppScope phía trên widget này');
    return scope!.services;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) => services != oldWidget.services;
}
