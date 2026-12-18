import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../core/api/api_exception.dart';
import '../../core/app_scope.dart';
import '../../core/profile_scope.dart';
import '../../core/utils/relative_time.dart';
import '../../data/models/order.dart';
import '../../shared/paging/paged_list.dart';
import '../../shared/selection/selection_set.dart';
import '../../shared/widgets/action_sheet.dart';
import '../../shared/widgets/header_search.dart';
import '../../shared/widgets/shimmer.dart';
import '../../shared/widgets/swipe_actions.dart';
import 'detail/order_detail_sections.dart' show copyToClipboard;
import 'order_filter_sheet.dart';
import 'order_list_filter.dart';
import 'order_row_summary.dart';
import 'actions/order_action_rules.dart';
import 'actions/order_actions.dart';
import 'actions/order_detail_actions.dart';
import 'order_status.dart';
import 'detail/order_detail_sheet.dart';
import 'widgets/order_status_text.dart';

/// Danh sách đơn: mỗi đơn một hàng, ngăn cách bằng đường kẻ.
class OrderListPage extends StatefulWidget {
  const OrderListPage({super.key, required this.search});

  /// Ô tìm kiếm trên header (khung app giữ): trang nghe từ khoá, gắn nút bộ lọc.
  final HeaderSearchController search;

  @override
  State<OrderListPage> createState() => _OrderListPageState();
}

class _OrderListPageState extends State<OrderListPage>
    with SingleTickerProviderStateMixin {
  /// Mỗi đơn kèm cả các dòng hàng nên payload nặng — giữ trang nhỏ.
  static const _pageSize = 20;

  /// Tab đầu "Tất cả" (`null`), sau đó là các trạng thái chuẩn.
  static final _tabStatuses = <String?>[null, ...orderStatusTabValues];

  final _scrollController = ScrollController();
  late final _tabController = TabController(
    length: _tabStatuses.length,
    vsync: this,
  );
  Timer? _searchDebounce;

  String _keyword = '';
  String? _status;
  OrderAdvancedFilter _advanced = const OrderAdvancedFilter();
  PagedList<OrderListRow> _orders = const PagedList();

  /// Đơn đang chọn (theo id). Có phần tử = đang ở chế độ chọn nhiều.
  SelectionSet<String> _selection = const SelectionSet();
  bool _loading = false;

  /// Đang tải lại từ trang 1 (lần đầu, đổi tab/lọc/từ khoá, kéo làm mới): danh sách cũ
  /// nhường chỗ cho shimmer để không bấm nhầm vào đơn sắp bị thay.
  bool _reloading = false;
  String? _error;

  /// Tăng mỗi lần đổi bộ lọc; response của lượt cũ về muộn thì bỏ.
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _attachSearch(widget.search);
    WidgetsBinding.instance.addPostFrameCallback((_) => _reload());
  }

  @override
  void dispose() {
    _detachSearch(widget.search);
    _searchDebounce?.cancel();
    _scrollController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels > position.maxScrollExtent - 400) _loadMore();
  }

  @override
  void didUpdateWidget(OrderListPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Gắn lại cả khi cùng controller: hot reload không chạy lại initState.
    _detachSearch(oldWidget.search);
    _attachSearch(widget.search);
  }

  void _attachSearch(HeaderSearchController search) {
    search.text.addListener(_onSearchChanged);
    search.onFilter = _openFilter;
  }

  void _detachSearch(HeaderSearchController search) {
    search.text.removeListener(_onSearchChanged);
    if (search.onFilter == _openFilter) search.onFilter = null;
  }

  void _onSearchChanged() {
    final value = widget.search.text.text;
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      final keyword = value.trim();
      if (keyword == _keyword) return;
      _keyword = keyword;
      _reload();
    });
  }

  void _selectStatus(String? status) {
    if (status == _status) return;
    setState(() => _status = status);
    _reload();
  }

  Future<void> _openFilter() async {
    final next = await showOrderFilterSheet(context, _advanced);
    if (next == null || next == _advanced || !mounted) return;
    setState(() => _advanced = next);
    _reload();
  }

  String? get _keywordOrNull => _keyword.isEmpty ? null : _keyword;

  OrderFilter _filter(int page) => _advanced.toSearch(
    page: page,
    pageSize: _pageSize,
    keyword: _keywordOrNull,
    status: _status,
  );

  /// Tải lại từ trang 1.
  Future<void> _reload() async {
    final generation = ++_generation;
    // Mọi thay đổi bộ lọc đều đi qua đây → số trên nút lọc của ô tìm kiếm.
    widget.search.filterCount = _advanced.activeCount;
    setState(() {
      _loading = true;
      _reloading = true;
      _error = null;
    });
    final services = AppScope.servicesOf(context);

    try {
      final page = await services.order.search(_filter(1));
      if (!mounted || generation != _generation) return;
      setState(() {
        _orders = const PagedList<OrderListRow>().append(
          page,
          keyOf: (order) => order.id,
        );
        // Đơn đã chọn mà không còn trong danh sách mới (đổi lọc) thì bỏ chọn.
        _selection = _selection.retainAll(_orders.items.map((o) => o.id));
      });
    } on ApiException catch (e) {
      if (!mounted || generation != _generation) return;
      setState(() => _error = e.message);
    } finally {
      if (mounted && generation == _generation) {
        setState(() {
          _loading = false;
          _reloading = false;
        });
      }
    }
  }

  Future<void> _loadMore() async {
    if (_loading || !_orders.hasMore || _error != null) return;
    final generation = _generation;
    setState(() => _loading = true);

    try {
      final page = await AppScope.servicesOf(context).order
          .search(_filter(_orders.nextPage));
      if (!mounted || generation != _generation) return;
      setState(() => _orders = _orders.append(page, keyOf: (o) => o.id));
    } on ApiException catch (e) {
      if (!mounted || generation != _generation) return;
      setState(() => _error = e.message);
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loading = false);
      }
    }
  }

  // --- Chế độ chọn nhiều -------------------------------------------------------------

  void _toggleSelect(String id) =>
      setState(() => _selection = _selection.toggle(id));

  void _selectAllLoaded() => setState(
    () => _selection = _selection.selectAll(_orders.items.map((o) => o.id)),
  );

  void _exitSelection() => setState(() => _selection = _selection.clear());

  /// Sao chép mã các đơn đã chọn, mỗi mã một dòng, theo thứ tự trong danh sách.
  /// Quyền thao tác của người dùng hiện tại (rỗng khi hồ sơ chưa tải xong).
  OrderPermissions get _perms =>
      OrderPermissions.of(ProfileScope.meOf(context));

  /// Mở chi tiết kèm thao tác theo quyền. Thao tác trong sheet đổi dữ liệu thì đóng sheet
  /// xong mới tải lại danh sách (tải ngay sẽ nháy shimmer sau lưng sheet vô ích).
  Future<void> _openDetail(OrderListRow order) async {
    final perms = _perms;
    var changed = false;
    await showOrderDetailSheet(
      context,
      orderId: order.id,
      preview: order,
      actions: orderActionBar(perms),
      itemActions: itemSwipeActions(perms),
      onChanged: () => changed = true,
    );
    if (changed && mounted) _reload();
  }

  /// Thao tác hàng loạt trên mọi dòng của các đơn đã chọn: mỗi mục ghi số dòng đủ điều
  /// kiện; mục không có dòng nào thì ẩn.
  Future<void> _openBulkActions() async {
    final perms = _perms;
    final refs = itemsOfOrders(
      _orders.items.where((o) => _selection.contains(o.id)),
    );
    final targets = {
      for (final a in const [
        ItemAction.pick,
        ItemAction.unpick,
        ItemAction.release,
        ItemAction.pause,
        ItemAction.hold,
        ItemAction.cancel,
      ])
        a: bulkTargets(refs, a, perms),
    }..removeWhere((_, list) => list.isEmpty);

    final chosen = await showActionSheet<ItemAction>(
      context,
      title: 'Thao tác ${_selection.count} đơn',
      subtitle: targets.isEmpty
          ? 'Không có dòng nào thao tác được'
          : 'Số trong ngoặc là số dòng đủ điều kiện',
      items: [
        for (final e in targets.entries)
          itemActionItem(e.key, count: e.value.length),
      ],
    );
    if (chosen == null || !mounted) return;
    final changed = await OrderActions.runItemAction(
      context,
      chosen,
      targets[chosen]!,
    );
    if (changed && mounted) _reload();
  }

  void _copySelectedCodes() {
    final codes = [
      for (final o in _orders.items)
        if (_selection.contains(o.id)) o.orderCode,
    ];
    copyToClipboard(context, codes.join('\n'), what: '${codes.length} mã đơn');
  }

  @override
  Widget build(BuildContext context) {
    final selecting = _selection.isActive;

    // Hàng trên cùng: thanh chọn nhiều thay chỗ hàng tab trạng thái, cùng chiều cao để
    // danh sách không nhảy. (Ô tìm kiếm nằm trên header, do khung app lo.)
    final Widget topBar;
    if (selecting) {
      topBar = _SelectionBar(
        key: const ValueKey('selection'),
        count: _selection.count,
        allSelected: _selection.containsAll(_orders.items.map((o) => o.id)),
        onClose: _exitSelection,
        onSelectAll: _selectAllLoaded,
        onCopy: _copySelectedCodes,
        onActions: _openBulkActions,
      );
    } else {
      topBar = _StatusTabs(
        key: const ValueKey('tabs'),
        controller: _tabController,
        statuses: _tabStatuses,
        onSelected: (index) => _selectStatus(_tabStatuses[index]),
      );
    }

    // Back: thoát chế độ chọn trước khi rời màn.
    return PopScope(
      canPop: !selecting,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && selecting) _exitSelection();
      },
      child: ColoredBox(
        color: Theme.of(context).colorScheme.surface,
        child: Column(
          children: [
            SizedBox(
              height: _topBarHeight,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween(
                      begin: const Offset(0.04, 0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
                child: topBar,
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: RefreshIndicator(onRefresh: _reload, child: _buildList()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList() {
    final theme = Theme.of(context);
    final now = DateTime.now();
    // Chừa chỗ cho tab bar nổi phía dưới (Scaffold.extendBody).
    final bottomPadding = MediaQuery.paddingOf(context).bottom + 16;

    if (_reloading) {
      // Shimmer thay cả danh sách; vẫn kéo được để RefreshIndicator chạy trơn.
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(bottom: bottomPadding),
        children: [
          SkeletonList(
            count: 9,
            rowBuilder: (_, i) => _OrderRowSkeleton(index: i),
          ),
        ],
      );
    }
    if (_orders.page == 0) {
      return _message(_error ?? 'Chưa tải được đơn hàng', retry: true);
    }
    if (_orders.isEmpty) {
      return _message(
        _keyword.isEmpty && _status == null && _advanced.isEmpty
            ? 'Chưa có đơn hàng nào'
            : 'Không có đơn khớp bộ lọc',
      );
    }

    // Hàng cuối: đang tải thêm / lỗi tải thêm / hết.
    final footerCount = _orders.hasMore || _error != null ? 1 : 0;

    final perms = _perms;
    return ListView.separated(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.only(bottom: bottomPadding),
      itemCount: _orders.items.length + footerCount,
      // Kẻ hết bề ngang để tách rõ từng đơn.
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        if (index < _orders.items.length) {
          final order = _orders.items[index];
          final selected = _selection.contains(order.id);
          // Trái → phải: chọn / bỏ chọn. Phải → trái: thao tác đơn (không có khi đang
          // chọn nhiều — lúc đó dùng nút "Thao tác" trên thanh chọn).
          final swipe = _selection.isActive
              ? null
              : orderSwipeActions(
                  this.context,
                  order,
                  perms,
                  onChanged: _reload,
                );
          return SwipeActions(
            key: ValueKey(order.id),
            start: SwipeStartAction(
              icon: selected
                  ? Icons.remove_circle_outline_rounded
                  : Icons.check_circle_outline_rounded,
              onTriggered: () => _toggleSelect(order.id),
            ),
            actions: swipe?.actions ?? const [],
            fullSwipe: swipe?.fullSwipe ?? false,
            child: _OrderRow(
              order: order,
              now: now,
              selecting: _selection.isActive,
              selected: selected,
              // Đang chọn: bấm hàng = chọn/bỏ; bình thường: mở chi tiết.
              onTap: _selection.isActive
                  ? () => _toggleSelect(order.id)
                  : () => _openDetail(order),
            ),
          );
        }
        if (_error != null) {
          return TextButton(
            onPressed: () {
              setState(() => _error = null);
              _loadMore();
            },
            child: Text(
              'Lỗi tải thêm — thử lại',
              style: TextStyle(color: theme.colorScheme.error),
            ),
          );
        }
        // Đang tải thêm trang: vài hàng shimmer nối tiếp danh sách.
        return SkeletonList(
          count: 2,
          rowBuilder: (_, i) => _OrderRowSkeleton(index: i),
        );
      },
    );
  }

  /// Thông báo giữa màn, vẫn kéo xuống để làm mới được.
  Widget _message(String text, {bool retry = false}) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        const SizedBox(height: 120),
        Center(child: Text(text, textAlign: TextAlign.center)),
        if (retry)
          Center(
            child: TextButton(onPressed: _reload, child: const Text('Thử lại')),
          ),
      ],
    );
  }
}

/// Thanh thay hàng tab khi đang chọn nhiều: thoát · số đã chọn · chọn tất cả · sao chép ·
/// Thao tác (menu hàng loạt).
class _SelectionBar extends StatelessWidget {
  const _SelectionBar({
    super.key,
    required this.count,
    required this.allSelected,
    required this.onClose,
    required this.onSelectAll,
    required this.onCopy,
    required this.onActions,
  });

  final int count;

  /// Đã chọn hết các đơn đang tải: ẩn nút "Chọn tất cả".
  final bool allSelected;
  final VoidCallback onClose;
  final VoidCallback onSelectAll;
  final VoidCallback onCopy;
  final VoidCallback onActions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      // Nằm trong hàng trên cùng cao [_topBarHeight], thay chỗ hàng tab.
      padding: const EdgeInsets.fromLTRB(4, 0, 8, 0),
      child: SizedBox(
        height: _topBarHeight,
        child: Row(
          children: [
            IconButton(
              tooltip: 'Thoát chọn',
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.close_rounded, size: 20),
              onPressed: onClose,
            ),
            Expanded(
              child: Text(
                '$count đã chọn',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (!allSelected)
              TextButton(
                onPressed: onSelectAll,
                child: const Text('Chọn tất cả'),
              ),
            IconButton(
              tooltip: 'Sao chép mã đơn',
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.copy_rounded, size: 19),
              onPressed: onCopy,
            ),
            const SizedBox(width: 4),
            FilledButton(
              style: FilledButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 14),
              ),
              onPressed: onActions,
              child: const Text('Thao tác'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Chiều cao hàng trên cùng (tab trạng thái / ô tìm kiếm / thanh chọn — cùng một chỗ).
const double _topBarHeight = 46;

/// Tabs trạng thái cuộn ngang, chỉ có tên.
class _StatusTabs extends StatelessWidget {
  const _StatusTabs({
    super.key,
    required this.controller,
    required this.statuses,
    required this.onSelected,
  });

  final TabController controller;
  final List<String?> statuses;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return TabBar(
      controller: controller,
      onTap: onSelected,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      labelPadding: const EdgeInsets.symmetric(horizontal: 12),
      labelColor: scheme.onSurface,
      unselectedLabelColor: scheme.onSurface.withValues(alpha: 0.6),
      labelStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
      unselectedLabelStyle: textTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w500,
      ),
      // Gạch chân mảnh, bo đầu, dài theo chữ.
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(color: scheme.primary, width: 2),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(2)),
      ),
      indicatorSize: TabBarIndicatorSize.label,
      // Không gợn sóng khi bấm tab — hàng tab phẳng, nhẹ.
      splashFactory: NoSplash.splashFactory,
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      dividerHeight: 0,
      tabs: [
        for (final status in statuses)
          Tab(
            // Bằng chiều cao hàng để gạch chân nằm sát đường kẻ dưới.
            height: _topBarHeight,
            text: status == null ? 'Tất cả' : orderStatusLabel(status),
          ),
      ],
    );
  }
}

/// Một đơn = một hàng ba dòng:
/// 1. mã đơn + nhãn trễ ............................ trạng thái
/// 2. sản phẩm dòng đầu (+n dòng khác) ............. tiến độ x/y chiếc
/// 3. số đơn seller · quốc gia · vận chuyển ........ thời gian tạo
class _OrderRow extends StatelessWidget {
  const _OrderRow({
    required this.order,
    required this.now,
    required this.onTap,
    this.selecting = false,
    this.selected = false,
  });

  final OrderListRow order;
  final DateTime now;
  final VoidCallback onTap;

  /// Đang ở chế độ chọn nhiều: hiện ô tích bên trái.
  final bool selecting;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurface = theme.colorScheme.onSurface;
    final muted = onSurface.withValues(alpha: 0.72);
    final small = theme.textTheme.bodySmall?.copyWith(color: muted);

    final products = orderProductsSummary([
      for (final item in order.items)
        orderLineLabel(
          productName: item.snapProductName,
          variant: item.variantName ?? item.snapVariantSku,
          quantity: item.quantity,
        ),
    ]);
    final progress = OrderProgress.sum([
      for (final item in order.items)
        (done: item.doneQty, quantity: item.quantity),
    ]);
    final shipping = orderShippingSummary(
      carrierNames: order.carrierNames,
      trackingNumbers: order.trackingNumbers,
    );
    // Chỉ trạng thái và nhãn trễ được dùng màu; phần còn lại đen/xám để màu không trùng nhau.

    InlineSpan meta(IconData icon, String text, {Color? color}) => TextSpan(
      children: [
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.only(right: 3),
            child: Icon(icon, size: 13, color: color ?? muted),
          ),
        ),
        TextSpan(
          text: text,
          style: color == null ? null : TextStyle(color: color),
        ),
      ],
    );
    const gap = TextSpan(text: '   ');

    // Bấm cả hàng: mở chi tiết, hoặc chọn/bỏ khi đang ở chế độ chọn (nơi gọi quyết định).
    return Material(
      color: selected ? const Color(0xFFF2F2F2) : theme.colorScheme.surface,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          child: Row(
            children: [
              // Ô tích trượt vào khi bật chế độ chọn.
              AnimatedSize(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                child: selecting
                    ? Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Icon(
                          selected
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          size: 22,
                          color: selected ? onSurface : muted,
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Dòng 1: mã + trễ | trạng thái.
                    Row(
                      children: [
                        // Mã + nhãn trễ chiếm hết phần còn lại, đẩy badge sát mép phải.
                        Expanded(
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  order.orderCode,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              if (slaLevelColor(order.slaLevel) != null) ...[
                                const SizedBox(width: 6),
                                SlaTag(
                                  slaLevel: order.slaLevel,
                                  lateItems: order.lateItemCount,
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        OrderStatusText(status: order.status),
                      ],
                    ),
                    const SizedBox(height: 5),

                    // Dòng 2: sản phẩm | tiến độ.
                    Row(
                      children: [
                        Icon(Icons.checkroom_rounded, size: 14, color: muted),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: products.first.isEmpty
                                      ? '${order.itemCount} dòng hàng'
                                      : products.first,
                                ),
                                if (products.more > 0)
                                  TextSpan(
                                    text: '  +${products.more} dòng',
                                    style: TextStyle(
                                      color: muted,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                              ],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: onSurface.withValues(alpha: 0.9),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        if (progress.total > 0)
                          Text(
                            '${progress.done}/${progress.total} chiếc',
                            style: small?.copyWith(
                              fontWeight: FontWeight.w600,
                              // Xong hết thì đen đậm, chưa xong thì xám.
                              color: progress.isComplete ? onSurface : muted,
                            ),
                          )
                        else
                          Text('${order.unitCount} chiếc', style: small),
                      ],
                    ),
                    const SizedBox(height: 4),

                    // Dòng 3: số đơn seller · quốc gia · vận chuyển | thời gian.
                    Row(
                      children: [
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              children: [
                                if (order.orderNumber case final number?
                                    when number.isNotEmpty) ...[
                                  meta(
                                    Icons.tag_rounded,
                                    shortOrderNumber(number),
                                  ),
                                  gap,
                                ],
                                if (order.shipCountryCode case final country?
                                    when country.isNotEmpty) ...[
                                  meta(Icons.public_rounded, country),
                                  gap,
                                ],
                                if (shipping == null)
                                  meta(
                                    Icons.local_shipping_outlined,
                                    'Chưa có vận đơn',
                                  )
                                else
                                  meta(
                                    Icons.local_shipping_rounded,
                                    [
                                      if (shipping.carriers.isNotEmpty)
                                        shipping.carriers,
                                      if (shipping.trackingCount > 1)
                                        '${shipping.trackingCount} kiện'
                                      else if (shipping.carriers.isEmpty)
                                        'Có tracking',
                                    ].join(' · '),
                                    // Có vận đơn: đen; chưa có: xám (mặc định).
                                    color: onSurface,
                                  ),
                              ],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: small,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          relativeTimeFromIso(order.createdAt, now: now),
                          style: small,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Khung xương của một hàng đơn — cùng bố cục ba dòng với [_OrderRow].
class _OrderRowSkeleton extends StatelessWidget {
  const _OrderRowSkeleton({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    // Lệch độ dài giữa các hàng cho tự nhiên.
    final wide = index.isEven;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SkeletonBox(width: wide ? 150 : 128, height: 14),
              const Spacer(),
              const SkeletonBox(width: 72, height: 12),
            ],
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              SkeletonBox(width: wide ? 190 : 230, height: 11),
              const Spacer(),
              const SkeletonBox(width: 52, height: 11),
            ],
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              const SkeletonBox(width: 64, height: 16),
              const SizedBox(width: 8),
              SkeletonBox(width: wide ? 96 : 120, height: 11),
              const Spacer(),
              const SkeletonBox(width: 40, height: 11),
            ],
          ),
        ],
      ),
    );
  }
}
