import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';

import '../../core/api/api_exception.dart';
import '../../core/app_scope.dart';
import '../../data/models/auth.dart';
import '../../data/models/schemas/auth_schema.dart';
import '../shell/main_shell.dart';
import 'email_suggestions.dart';
import 'login_session.dart';
import 'workshop_picker_sheet.dart';
import 'widgets/floating_background.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  /// Tên route, để biết đang đứng ở màn đăng nhập (khỏi điều hướng lại khi gặp 401).
  static const routeName = '/login';

  static Route<void> route() => PageRouteBuilder<void>(
    settings: const RouteSettings(name: routeName),
    pageBuilder: (_, _, _) => const LoginPage(),
    transitionsBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  );

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _loading = false;
  bool _obscurePassword = true;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  /// Ô email có gợi ý đuôi email bên dưới khi đang gõ.
  Widget _buildEmailField() {
    return LayoutBuilder(
      builder: (context, constraints) => RawAutocomplete<String>(
        textEditingController: _emailController,
        focusNode: _emailFocus,
        optionsBuilder: (value) => emailSuggestions(value.text),
        // Chọn gợi ý là email đã đủ: sang luôn ô mật khẩu.
        onSelected: (_) => _passwordFocus.requestFocus(),
        fieldViewBuilder: (context, controller, focusNode, _) => TextFormField(
          controller: controller,
          focusNode: focusNode,
          enabled: !_loading,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autocorrect: false,
          enableSuggestions: false,
          textCapitalization: TextCapitalization.none,
          autofillHints: const [AutofillHints.email],
          onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
          decoration: const InputDecoration(
            labelText: 'Email',
            prefixIcon: Icon(Icons.mail_outline_rounded),
          ),
          validator: (value) {
            final email = value?.trim() ?? '';
            if (email.isEmpty) return 'Nhập email';
            if (!email.contains('@')) return 'Email không hợp lệ';
            return null;
          },
        ),
        optionsViewBuilder: (context, onSelected, options) => Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Material(
              color: Theme.of(context).colorScheme.surface,
              elevation: 4,
              borderRadius: AppTheme.borderRadius,
              clipBehavior: Clip.antiAlias,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: constraints.maxWidth,
                  maxHeight: 240,
                ),
                child: ListView(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  children: [
                    for (final option in options)
                      ListTile(
                        dense: true,
                        leading: const Icon(
                          Icons.alternate_email_rounded,
                          size: 18,
                        ),
                        title: Text(option),
                        onTap: () => onSelected(option),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    final services = AppScope.servicesOf(context);
    setState(() {
      _loading = true;
      _errorMessage = null;
    });

    try {
      final data = await services.auth.login(
        PasswordLoginInput(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        ),
      );
      final outcome = applyLoginSession(services.api.session, data);

      if (outcome.needsWorkshopSelection) {
        final workshops = selectableWorkshops(data.workshops);
        if (workshops.isEmpty) {
          // Không có xưởng nào chọn được: phiên vô dụng, đăng xuất lại.
          services.api.session.clear();
          setState(
            () => _errorMessage =
                'Tài khoản chưa thuộc xưởng nào đang hoạt động.',
          );
          return;
        }

        if (!mounted) return;
        final chosen = workshops.length == 1
            ? workshops.single
            : await _pickWorkshop(workshops);
        if (chosen == null) {
          // Đóng danh sách mà không chọn = huỷ đăng nhập, quay lại form.
          services.api.session.clear();
          return;
        }
        services.api.session.setWorkshop(id: chosen.id, code: chosen.code);
      }

      if (!mounted) return;
      Navigator.of(context).pushReplacement(MainShell.route());
    } on ApiException catch (e) {
      // 401/403/429 mang sẵn câu rõ ràng từ BE: sai email/mật khẩu, chưa đặt mật khẩu, bị
      // khoá, quá số lần. BE không gửi câu nào thì mới dùng câu dự phòng.
      final serverMessage = e.dataMap['message'];
      setState(
        () => _errorMessage = switch (e) {
          _ when serverMessage is String && serverMessage.isNotEmpty =>
            e.message,
          _ when e.isNetworkError => e.message,
          _ when e.statusCode == 429 =>
            'Đăng nhập quá nhiều lần, thử lại sau 15 phút.',
          _ => 'Không đăng nhập được, vui lòng thử lại.',
        },
      );
      _passwordController.clear();
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  /// Danh sách chọn xưởng. Đóng được (bấm ra ngoài, vuốt xuống, nút ✕): khi đó trả `null`.
  Future<Workshop?> _pickWorkshop(List<Workshop> workshops) =>
      showWorkshopPicker(context, workshops);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: FloatingBackground()),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: AutofillGroup(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Grinting',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.displaySmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Đăng nhập để tiếp tục',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.6,
                            ),
                          ),
                        ),
                        const SizedBox(height: 36),
                        _buildEmailField(),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _passwordController,
                          focusNode: _passwordFocus,
                          enabled: !_loading,
                          obscureText: _obscurePassword,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.password],
                          onFieldSubmitted: (_) => _submit(),
                          decoration: InputDecoration(
                            labelText: 'Mật khẩu',
                            prefixIcon: const Icon(Icons.lock_outline_rounded),
                            suffixIcon: IconButton(
                              tooltip: _obscurePassword
                                  ? 'Hiện mật khẩu'
                                  : 'Ẩn mật khẩu',
                              onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                              ),
                            ),
                          ),
                          validator: (value) =>
                              (value ?? '').isEmpty ? 'Nhập mật khẩu' : null,
                        ),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 200),
                          child: _errorMessage == null
                              ? const SizedBox(height: 24)
                              : Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  child: Text(
                                    _errorMessage!,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.error,
                                    ),
                                  ),
                                ),
                        ),
                        SizedBox(
                          height: 50,
                          child: FilledButton(
                            onPressed: _loading ? null : _submit,
                            child: _loading
                                ? const SizedBox.square(
                                    dimension: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text('Đăng nhập'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
