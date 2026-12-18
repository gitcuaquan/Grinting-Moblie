import 'package:material_ui/material_ui.dart';

import '../../core/profile_scope.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/header_search.dart';
import '../../shared/widgets/shimmer.dart';
import 'home_shortcuts.dart';
import 'home_dashboard.dart';
import 'shortcut_usage_store.dart';

/// Trang chủ, từ trên xuống:
/// 1. **Hay dùng** — 7 lối tắt bấm nhiều nhất (đếm trên máy; chưa bấm thì theo bộ mặc định)
///    + ô **Bộ công cụ** mở sheet chứa mọi chức năng mà 5 tab dưới không có chỗ, xếp nhóm
///    như menu web. Tất cả lọc theo quyền.
/// 2. Số liệu xưởng ([HomeDashboard]).
///
/// Ô 🔍 trên header tìm chức năng theo tên (không cần gõ dấu).
class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.search, this.profileFailed = false});

  final HeaderSearchController search;

  /// Tải hồ sơ lỗi: không biết quyền → hiện hết lối tắt (máy chủ vẫn chặn khi vào màn).
  final bool profileFailed;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _usage = ShortcutUsageStore.instance;

  @override
  void initState() {
    super.initState();
    _attach(widget.search);
    _usage.addListener(_onQuery);
    _usage.load();
  }

  @override
  void didUpdateWidget(HomePage old) {
    super.didUpdateWidget(old);
    if (old.search != widget.search) {
      _detach(old.search);
      _attach(widget.search);
    }
  }

  @override
  void dispose() {
    _usage.removeListener(_onQuery);
    _detach(widget.search);
    super.dispose();
  }

  void _attach(HeaderSearchController c) {
    c.addListener(_onSearchState);
    c.text.addListener(_onQuery);
  }

  void _detach(HeaderSearchController c) {
    c.removeListener(_onSearchState);
    c.text.removeListener(_onQuery);
  }

  /// Đóng ô tìm thì xoá chữ: mở lại là trang lối tắt sạch.
  void _onSearchState() {
    if (!widget.search.isOpen && widget.search.text.text.isNotEmpty) {
      widget.search.text.clear();
    }
    setState(() {});
  }

  void _onQuery() => setState(() {});

  void _open(HomeShortcut s) {
    widget.search.close();
    _usage.record(s.destination);
    // Chưa màn nào làm xong trên mobile; làm xong thì đặt `ready: true` và mở ở đây.
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('“${s.label}” chưa có trên mobile, đang làm.')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final me = ProfileScope.meOf(context);
    final bottom = MediaQuery.paddingOf(context).bottom + 24;
    final surface = Theme.of(context).colorScheme.surface;

    final query = widget.search.text.text;
    if (widget.search.isOpen && query.trim().isNotEmpty) {
      return ColoredBox(
        color: surface,
        child: _SearchResults(
          query: query,
          results: me == null && !widget.profileFailed
              ? const []
              : searchShortcuts(
                  visibleShortcutGroups(
                    homeShortcutGroups,
                    me?.permissions.toSet(),
                  ),
                  query,
                ),
          bottom: bottom,
          onOpen: _open,
        ),
      );
    }

    // Hay dùng lên đầu, số liệu bên dưới. Chưa biết quyền thì shimmer khung lưới.
    final groups = visibleShortcutGroups(
      homeShortcutGroups,
      me?.permissions.toSet(),
    );
    final header = <Widget>[
      // Không tiêu đề: lưới lối tắt đứng ngay đầu trang, chỉ chừa chút khoảng trên.
      const SizedBox(height: 8),
      if (me == null && !widget.profileFailed)
        const _GridSkeleton(rows: 2)
      else
        _ShortcutGrid(
          children: [
            for (final s in frequentShortcuts(groups, _usage.counts))
              _ShortcutTile(item: s, onTap: () => _open(s)),
            _ToolboxTile(onTap: () => _openToolbox(groups)),
          ],
        ),
    ];
    return HomeDashboard(header: header);
  }

  /// Sheet "Bộ công cụ": mọi chức năng theo nhóm. Sheet là route riêng (ngoài
  /// [ProfileScope]) nên nhận sẵn nhóm đã lọc quyền.
  Future<void> _openToolbox(List<HomeShortcutGroup> groups) async {
    widget.search.close();
    final chosen = await showModalBottomSheet<HomeShortcut>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.8,
        minChildSize: 0.4,
        maxChildSize: 1,
        builder: (context, controller) => ListView(
          controller: controller,
          padding: EdgeInsets.only(
            bottom: MediaQuery.paddingOf(context).bottom + 16,
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Bộ công cụ',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            for (final g in groups) ...[
              _GroupTitle(g.title),
              _ShortcutGrid(
                children: [
                  for (final s in g.items)
                    _ShortcutTile(
                      item: s,
                      onTap: () => Navigator.of(context).pop(s),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
    if (chosen != null && mounted) _open(chosen);
  }
}

const _columns = 4;

class _GroupTitle extends StatelessWidget {
  const _GroupTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
      child: Text(
        text.toUpperCase(),
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

/// Lưới 4 cột: ô icon + tên tối đa 2 dòng.
class _ShortcutGrid extends StatelessWidget {
  const _ShortcutGrid({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: LayoutBuilder(
        builder: (context, box) {
          final w = box.maxWidth / _columns;
          return Wrap(
            children: [for (final c in children) SizedBox(width: w, child: c)],
          );
        },
      ),
    );
  }
}

/// Ô cuối khối "Hay dùng": mở sheet mọi chức năng. Nền đen cho nổi khỏi các ô thường.
class _ToolboxTile extends StatelessWidget {
  const _ToolboxTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => _TileFrame(
    icon: Icons.apps_rounded,
    label: 'Bộ công cụ',
    strong: true,
    onTap: onTap,
  );
}

class _ShortcutTile extends StatelessWidget {
  const _ShortcutTile({required this.item, required this.onTap});

  final HomeShortcut item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) =>
      _TileFrame(icon: item.icon, label: item.label, onTap: onTap);
}

/// Khung chung của một ô: icon trong ô vuông bo góc + tên tối đa 2 dòng.
class _TileFrame extends StatelessWidget {
  const _TileFrame({
    required this.icon,
    required this.label,
    required this.onTap,
    this.strong = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  /// Nền đen chữ trắng (ô đặc biệt); thường là nền xám nhạt.
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurface = theme.colorScheme.onSurface;
    return InkWell(
      borderRadius: AppTheme.borderRadius,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: strong ? onSurface : const Color(0xFFF0F1F3),
                borderRadius: AppTheme.borderRadiusLg,
              ),
              child: Icon(
                icon,
                size: 22,
                color: strong
                    ? theme.colorScheme.surface
                    : onSurface.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                height: 1.25,
                fontWeight: strong ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchResults extends StatelessWidget {
  const _SearchResults({
    required this.query,
    required this.results,
    required this.bottom,
    required this.onOpen,
  });

  final String query;
  final List<({HomeShortcut item, String group})> results;
  final double bottom;
  final ValueChanged<HomeShortcut> onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    if (results.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          'Không thấy chức năng “${query.trim()}”',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: muted),
        ),
      );
    }
    return ListView(
      padding: EdgeInsets.only(top: 4, bottom: bottom),
      children: [
        for (final r in results)
          ListTile(
            onTap: () => onOpen(r.item),
            leading: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F1F3),
                borderRadius: AppTheme.borderRadius,
              ),
              child: Icon(r.item.icon, size: 19),
            ),
            title: Text(r.item.label),
            subtitle: Text(
              r.item.ready ? r.group : '${r.group} · sắp có',
              style: theme.textTheme.bodySmall?.copyWith(color: muted),
            ),
          ),
      ],
    );
  }
}

class _GridSkeleton extends StatelessWidget {
  const _GridSkeleton({required this.rows});

  final int rows;

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            for (var r = 0; r < rows; r++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    for (var i = 0; i < _columns; i++)
                      Expanded(
                        child: Column(
                          children: [
                            SkeletonBox(
                              width: 48,
                              height: 48,
                              radius: AppTheme.borderRadiusLg,
                            ),
                            const SizedBox(height: 8),
                            const SkeletonBox(width: 52, height: 9),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
