import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';

import '../../core/api/api_exception.dart';
import '../../core/app_scope.dart';
import '../../data/models/auth.dart';
import '../auth/login_page.dart';
import '../auth/login_session.dart';
import '../auth/workshop_picker_sheet.dart';
import 'main_shell.dart';

/// Menu người dùng, trượt từ trái sang phải khi bấm avatar ở header.
///
/// Thông tin người dùng đang là dữ liệu tạm; khi có luồng đăng nhập sẽ lấy từ
/// `AuthService.getMe()` (`MeData.user`, `activeWorkshop`).
class UserDrawer extends StatelessWidget {
  const UserDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.55);
    final workshopCode = AppScope.servicesOf(context).api.session.workshopCode;

    return Drawer(
      backgroundColor: theme.colorScheme.surface,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Thẻ người dùng.
            Container(
              margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: AppTheme.borderRadiusLg,
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    child: const Icon(Icons.person_rounded, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Người dùng',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.factory_outlined,
                              size: 14,
                              color: muted,
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                workshopCode ?? 'Chưa chọn xưởng',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: muted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Text(
                'TÀI KHOẢN',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: muted,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ),
            const _DrawerItem(icon: Icons.badge_outlined, label: 'Hồ sơ'),
            _DrawerItem(
              icon: Icons.swap_horiz_rounded,
              label: 'Chuyển xưởng',
              onTap: () => _switchWorkshop(context),
            ),
            const _DrawerItem(
              icon: Icons.lock_outline_rounded,
              label: 'Đổi mật khẩu',
            ),

            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: SizedBox(
                height: 46,
                child: OutlinedButton.icon(
                  onPressed: () => _logout(context),
                  icon: const Icon(Icons.logout_rounded, size: 20),
                  label: const Text('Đăng xuất'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.colorScheme.error,
                    side: BorderSide(
                      color: theme.colorScheme.error.withValues(alpha: 0.4),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: AppTheme.borderRadius,
                    ),
                    textStyle: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Thu hồi phiên ở BE rồi về màn đăng nhập. Lỗi mạng hay phiên đã hết hạn thì vẫn xoá phiên
/// phía app — người dùng bấm đăng xuất là phải ra được.
Future<void> _logout(BuildContext context) async {
  final services = AppScope.servicesOf(context);
  final navigator = Navigator.of(context);
  try {
    await services.auth.logout();
  } on ApiException {
    // Bỏ qua: phiên phía app vẫn bị xoá bên dưới.
  }
  services.api.session.clear();
  navigator.pushAndRemoveUntil(LoginPage.route(), (_) => false);
}

/// Chuyển xưởng như bên web (`switchFactory` ở `layouts/default.vue`): lấy danh sách xưởng
/// mới nhất, chọn, ghi xưởng vào phiên rồi dựng lại cả app — dữ liệu lẫn quyền của xưởng cũ
/// không được sót lại ở màn nào.
Future<void> _switchWorkshop(BuildContext context) async {
  final services = AppScope.servicesOf(context);
  final session = services.api.session;
  final navigator = Navigator.of(context);
  final messenger = ScaffoldMessenger.of(context);
  void notify(String text) =>
      messenger.showSnackBar(SnackBar(content: Text(text)));

  navigator.pop(); // đóng drawer

  // Vòng chờ lúc gọi /auth/me. Giữ route để gỡ đúng nó: nếu 401, onUnauthorized đã thay cả
  // stack bằng màn đăng nhập — pop mù lúc đó sẽ gỡ nhầm màn đăng nhập.
  final loading = DialogRoute<void>(
    context: navigator.context,
    barrierDismissible: false,
    builder: (_) => const Center(child: CircularProgressIndicator()),
  );
  navigator.push(loading);

  MeData me;
  try {
    me = await services.auth.getMe();
  } on ApiException catch (e) {
    if (loading.isActive) navigator.removeRoute(loading);
    if (e.statusCode != 401) notify(e.message);
    return;
  }
  if (!loading.isActive) return;
  navigator.removeRoute(loading);

  final currentId = session.workshopId;
  if (switchTargets(me.workshops, currentId).isEmpty) {
    notify('Tài khoản chỉ thuộc một xưởng đang hoạt động.');
    return;
  }

  final navContext = navigator.context;
  if (!navContext.mounted) return;
  final chosen = await showWorkshopPicker(
    navContext,
    selectableWorkshops(me.workshops),
    currentId: currentId,
    title: 'Chuyển xưởng',
  );
  if (chosen == null || chosen.id == currentId) return;

  session.setWorkshop(id: chosen.id, code: chosen.code);
  navigator.pushAndRemoveUntil(MainShell.route(), (_) => false);
  notify('Đã chuyển sang xưởng ${chosen.name}');
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({required this.icon, required this.label, this.onTap});

  final IconData icon;
  final String label;

  /// `null`: chưa nối chức năng, bấm chỉ đóng menu.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.35);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: AppTheme.borderRadius),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        horizontalTitleGap: 14,
        minLeadingWidth: 22,
        leading: Icon(icon, size: 22, color: theme.colorScheme.onSurface),
        title: Text(label, style: theme.textTheme.bodyLarge),
        trailing: Icon(Icons.chevron_right_rounded, size: 20, color: muted),
        onTap: onTap ?? () => Navigator.of(context).pop(),
      ),
    );
  }
}
