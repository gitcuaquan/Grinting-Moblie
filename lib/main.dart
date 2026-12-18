import 'package:material_ui/material_ui.dart';

import 'core/api/api_client.dart';
import 'core/api/persistent_session_store.dart';
import 'core/app_scope.dart';
import 'core/theme/app_theme.dart';
import 'data/services/services.dart';
import 'features/auth/login_page.dart';
import 'features/shell/main_shell.dart';

final _navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final session = await PersistentSessionStore.load(SecureSessionBackend());
  final api = ApiClient(session: session);
  final services = Services(api);

  // 401: ApiClient đã xoá token + xưởng; đưa về màn đăng nhập (trừ khi đang đứng sẵn ở đó,
  // VD sai mật khẩu — điều hướng lại sẽ xoá mất câu báo lỗi).
  api.onUnauthorized = () {
    final navigator = _navigatorKey.currentState;
    if (navigator == null) return;
    String? currentRoute;
    navigator.popUntil((route) {
      currentRoute = route.settings.name;
      return true;
    });
    if (currentRoute == LoginPage.routeName) return;
    navigator.pushAndRemoveUntil(LoginPage.route(), (_) => false);
  };

  runApp(
    AppScope(
      services: services,
      child: GrintingApp(loggedIn: session.hasSession),
    ),
  );
}

class GrintingApp extends StatelessWidget {
  const GrintingApp({super.key, required this.loggedIn});

  /// Có phiên đã lưu thì mở thẳng màn chính. Token hết hạn → request đầu tiên trả 401,
  /// `onUnauthorized` đưa về màn đăng nhập.
  final bool loggedIn;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grinting',
      debugShowCheckedModeBanner: false,
      navigatorKey: _navigatorKey,
      theme: AppTheme.light,
      onGenerateRoute: (_) => loggedIn ? MainShell.route() : LoginPage.route(),
    );
  }
}
