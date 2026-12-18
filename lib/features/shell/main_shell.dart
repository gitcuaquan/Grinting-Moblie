import 'package:material_ui/material_ui.dart';

import '../../core/api/api_exception.dart';
import '../../core/app_scope.dart';
import '../../core/profile_scope.dart';
import '../../data/models/auth.dart';
import '../../shared/widgets/app_header.dart';
import '../../shared/widgets/curved_tab_bar.dart';
import '../../shared/widgets/header_search.dart';
import '../home/home_greeting.dart';
import '../home/home_page.dart';
import '../orders/order_list_page.dart';
import 'user_drawer.dart';

/// Cấu hình một tab của khung chính: nút ở tab bar, header, nội dung.
class _ShellTab {
  const _ShellTab({
    required this.item,
    required this.build,
    this.headerShadow = true,
    this.searchHint,
    this.title,
  });

  final CurvedTabItem item;
  final Widget Function(HeaderSearchController? search, _Profile profile) build;

  /// Bóng dưới header. Tắt khi màn có thanh riêng dính ngay dưới header (VD hàng tab).
  final bool headerShadow;

  /// Có giá trị = tab được tìm kiếm trên header (nút 🔍 + ô tìm thay header).
  final String? searchHint;

  /// Tiêu đề header riêng; `null` = tên tab. Nhận hồ sơ người dùng (`null` khi chưa tải).
  final Widget Function(_Profile profile)? title;
}

/// Hồ sơ người dùng hiện tại cho header: [me] `null` khi đang tải hoặc tải lỗi ([failed]).
typedef _Profile = ({MeData? me, bool failed});

/// Khung chính: 5 tab dưới, **Trang chủ ở giữa** và luôn là tab mở đầu tiên sau khi đăng
/// nhập (cả khi chuyển xưởng — khung được dựng lại). Mỗi tab giữ trạng thái nhờ IndexedStack.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  static Route<void> route() => PageRouteBuilder<void>(
    pageBuilder: (_, _, _) => const MainShell(),
    transitionsBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  );

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  static final _tabs = <_ShellTab>[
    _ShellTab(
      item: const CurvedTabItem(
        icon: Icons.receipt_long_outlined,
        activeIcon: Icons.receipt_long_rounded,
        label: 'Đơn hàng',
      ),
      // Hàng tab trạng thái dính ngay dưới header → không bóng để liền một khối.
      headerShadow: false,
      searchHint: 'Tìm mã đơn, số đơn seller…',
      build: (search, _) => OrderListPage(search: search!),
    ),
    _ShellTab(
      item: const CurvedTabItem(
        icon: Icons.bar_chart_rounded,
        activeIcon: Icons.bar_chart_rounded,
        label: 'Báo cáo',
      ),
      build: (_, _) => const _PlaceholderPage(title: 'Báo cáo'),
    ),
    _ShellTab(
      item: const CurvedTabItem(
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
        label: 'Trang chủ',
      ),
      // Header chào người dùng thay cho chữ "Trang chủ".
      title: (profile) => HomeGreeting(
        fullName: profile.me?.user.fullName,
        failed: profile.failed,
      ),
      // Trang lối tắt: 🔍 tìm chức năng theo tên.
      searchHint: 'Tìm chức năng…',
      build: (search, profile) =>
          HomePage(search: search!, profileFailed: profile.failed),
    ),
    _ShellTab(
      item: const CurvedTabItem(
        icon: Icons.precision_manufacturing_outlined,
        activeIcon: Icons.precision_manufacturing_rounded,
        label: 'Sản xuất',
      ),
      build: (_, _) => const _PlaceholderPage(title: 'Sản xuất'),
    ),
    _ShellTab(
      item: const CurvedTabItem(
        icon: Icons.inventory_2_outlined,
        activeIcon: Icons.inventory_2_rounded,
        label: 'Kho',
      ),
      build: (_, _) => const _PlaceholderPage(title: 'Kho'),
    ),
  ];

  /// Trang chủ: tab giữa.
  static final _homeIndex = _tabs.length ~/ 2;

  late int _index = _homeIndex;

  /// Controller tìm kiếm cho các tab có [_ShellTab.searchHint], theo vị trí tab.
  late final Map<int, HeaderSearchController> _searchable = {
    for (var i = 0; i < _tabs.length; i++)
      if (_tabs[i].searchHint case final hint?)
        i: HeaderSearchController(hint: hint),
  };

  HeaderSearchController? get _search => _searchable[_index];

  /// Hồ sơ người dùng (tên, quyền, xưởng) — tải một lần khi dựng khung.
  _Profile _profile = (me: null, failed: false);

  /// Cùng hồ sơ, đưa xuống các tab qua [ProfileScope] (quyền thao tác đơn…).
  final _me = ValueNotifier<MeData?>(null);

  @override
  void initState() {
    super.initState();
    for (final search in _searchable.values) {
      search.addListener(_onSearchChanged);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadProfile());
  }

  Future<void> _loadProfile() async {
    try {
      final me = await AppScope.servicesOf(context).auth.getMe();
      if (!mounted) return;
      _me.value = me;
      setState(() => _profile = (me: me, failed: false));
    } on ApiException {
      if (mounted) setState(() => _profile = (me: null, failed: true));
    }
  }

  @override
  void dispose() {
    _me.dispose();
    for (final search in _searchable.values) {
      search.dispose();
    }
    super.dispose();
  }

  /// Ô tìm kiếm mở/đóng → đổi header.
  void _onSearchChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final tab = _tabs[_index];
    final search = _search;
    final searching = search?.isOpen ?? false;
    final scheme = Theme.of(context).colorScheme;

    // Back khi đang mở ô tìm kiếm: thu ô lại thay vì rời app.
    return PopScope(
      canPop: !searching,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && searching) search!.close();
      },
      child: ProfileScope(
        notifier: _me,
        child: Scaffold(
          // Cho nội dung chạy dưới phần vòng tròn nhô lên của tab bar.
          extendBody: true,
          appBar: AppHeader(
            shadow: tab.headerShadow,
            // Đang tìm: ô tìm kiếm thay cả header (tiêu đề + nút).
            titleSpacing: searching ? 0 : 16,
            title: AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: searching
                  ? HeaderSearchBar(key: ValueKey(search), controller: search!)
                  : KeyedSubtree(
                      key: ValueKey(_index),
                      child:
                          tab.title?.call(_profile) ??
                          AppHeaderTitle(tab.item.label),
                    ),
            ),
            actions: [
              if (!searching) ...[
                if (search != null) HeaderSearchButton(controller: search),
                Builder(
                  builder: (context) => IconButton(
                    tooltip: 'Tài khoản',
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Scaffold.of(context).openDrawer(),
                    icon: CircleAvatar(
                      radius: 13,
                      backgroundColor: scheme.primary,
                      foregroundColor: scheme.onPrimary,
                      child: const Icon(Icons.person_rounded, size: 17),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
          // Menu người dùng trượt từ trái sang phải.
          drawer: const UserDrawer(),
          body: IndexedStack(
            index: _index,
            children: [
              for (var i = 0; i < _tabs.length; i++)
                _tabs[i].build(_searchable[i], _profile),
            ],
          ),
          bottomNavigationBar: CurvedTabBar(
            items: [for (final t in _tabs) t.item],
            currentIndex: _index,
            onTap: (i) => setState(() => _index = i),
          ),
        ),
      ),
    );
  }
}

/// Trang tạm cho tới khi có màn hình thật.
class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
    );
  }
}
