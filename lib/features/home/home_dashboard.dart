import 'package:material_ui/material_ui.dart';

import '../../core/api/api_exception.dart';
import '../../core/app_scope.dart';
import '../../data/models/carrier_tracking.dart';
import '../../data/models/dashboard.dart';
import '../../data/models/production_sla.dart';
import '../../shared/widgets/shimmer.dart';
import '../orders/detail/design_display.dart' show formatThousands;
import '../orders/order_status.dart';
import 'home_summary.dart';

/// Số liệu xưởng trên Trang chủ: các khối gọn cho điện thoại.
/// 1. **Xưởng lúc này** — số đếm tức thời theo dòng chảy: chờ duyệt → trên chuyền → máy →
///    chờ kiểm → chờ đóng gói → chưa bàn giao.
/// 2. **Cần xử lý** — chỉ các việc đang có (chậm SLA, thiếu phôi, tracking chậm, đơn mở lâu).
/// 3. **Đơn nhận 7 ngày** — tổng, trung bình, cột theo ngày.
///
/// Bỏ so với web: năng suất thợ/máy, tài chính, top phôi, chọn kỳ — số liệu phân tích cần
/// màn lớn, không phải thứ cần xem nhanh trên điện thoại.
class HomeDashboard extends StatefulWidget {
  const HomeDashboard({
    super.key,
    this.header = const [],
    this.footer = const [],
  });

  /// Khối đặt trên cùng, cuộn chung với số liệu (VD lối tắt hay dùng).
  final List<Widget> header;

  /// Khối nối thêm cuối trang, cuộn chung với số liệu (VD lối tắt chức năng).
  final List<Widget> footer;

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

/// Một nguồn số liệu: đang tải / có giá trị / lỗi.
class _Slot<T> {
  T? value;
  String? error;
  bool loading = true;

  /// Đã từng gọi API chưa. Nguồn thêm vào khi màn đang mở (hot reload) thì chưa — lúc đó
  /// [loading] mặc định `true` mà không có lượt tải nào, phải tự kích lại.
  bool requested = false;

  Future<void> load(Future<T> Function() fetch) async {
    requested = true;
    loading = true;
    error = null;
    try {
      value = await fetch();
    } on ApiException catch (e) {
      error = e.message;
    } catch (_) {
      // Lỗi giải mã/khác: chỉ khối này báo lỗi, các khối còn lại vẫn hiện.
      error = 'Không đọc được số liệu';
    } finally {
      loading = false;
    }
  }
}

class _HomeDashboardState extends State<HomeDashboard> {
  List<_Slot<Object?>> get _slots => [
    _kpis,
    _sla,
    _stock,
    _slowTracking,
    _daily,
    _attention,
  ];

  @override
  void reassemble() {
    super.reassemble();
    // Hot reload thêm nguồn mới: nguồn chưa từng gọi API sẽ kẹt shimmer mãi → tải lại.
    if (_slots.any((slot) => !slot.requested)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _reload();
      });
    }
  }

  final _kpis = _Slot<DashboardKpis>();
  final _sla = _Slot<ProductionSlaSummary>();
  final _stock = _Slot<DashboardStockAlerts>();
  final _slowTracking = _Slot<SlowArrivalSummary>();
  final _daily = _Slot<DashboardOrdersDaily>();
  final _attention = _Slot<DashboardAttention>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _reload());
  }

  /// Tải lại cả năm nguồn song song; mỗi khối hiện shimmer tới khi nguồn của nó xong.
  Future<void> _reload() async {
    final s = AppScope.servicesOf(context);
    setState(() {
      for (final slot in _slots) {
        slot.loading = true;
      }
    });
    Future<void> run<T>(_Slot<T> slot, Future<T> Function() fetch) =>
        slot.load(fetch).whenComplete(() {
          if (mounted) setState(() {});
        });
    await Future.wait([
      run(_kpis, s.report.getDashboardKpis),
      run(_attention, s.report.getDashboardAttention),
      run(_sla, s.production.getSlaSummary),
      run(_stock, s.report.getDashboardStockAlerts),
      run(
        _slowTracking,
        () async =>
            (await s.shipping.getCarrierTrackingSlowSummary()).slowArrival,
      ),
      run(
        _daily,
        () => s.report.getDashboardOrdersDaily(DashboardOrdersDailyRange.d7),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    // Chừa chỗ cho tab bar nổi phía dưới (Scaffold.extendBody).
    final bottom = MediaQuery.paddingOf(context).bottom + 24;
    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: RefreshIndicator(
        onRefresh: _reload,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(bottom: bottom),
          children: [
            ...widget.header,
            const _SectionTitle('Xưởng lúc này'),
            _buildKpis(),
            const _SectionTitle('Cần xử lý'),
            _buildAlerts(),
            ..._buildShortages(),
            const _SectionTitle('Đơn nhận 7 ngày'),
            _buildDaily(),
            ...widget.footer,
          ],
        ),
      ),
    );
  }

  // --- Xưởng lúc này -----------------------------------------------------------------

  Widget _buildKpis() {
    final k = _kpis.value;
    if (_kpis.loading) return const _KpiGrid.skeleton();
    if (k == null) {
      return _ErrorLine(message: _kpis.error, onRetry: _reload);
    }
    return _KpiGrid(
      tiles: [
        _KpiTile(
          label: 'Chờ duyệt',
          value: formatThousands(k.pendingOrders),
          unit: 'đơn',
          sub: '${formatThousands(k.pendingItems)} dòng chờ',
        ),
        _KpiTile(
          label: 'Trên chuyền',
          value: formatThousands(k.unitsOnLine),
          unit: 'chiếc',
          sub: '${formatThousands(k.unitsRunning)} đang chạy bước',
        ),
        _KpiTile(
          label: 'Máy đang chạy',
          value: '${k.machinesRunning}/${k.machinesTotal}',
          sub: 'Máy có bước đang chạy',
        ),
        _KpiTile(
          label: 'Chờ kiểm',
          value: formatThousands(k.qcWaiting),
          unit: 'chiếc',
          sub: 'Xong sản xuất',
        ),
        _KpiTile(
          label: 'Chờ đóng gói',
          value: formatThousands(k.packReadyOrders),
          unit: 'đơn',
          sub: '${formatThousands(k.gatheringOrders)} đơn đang gom',
        ),
        _KpiTile(
          label: 'Chưa bàn giao',
          value: formatThousands(k.shipmentsUnsent),
          unit: 'vận đơn',
          sub: 'Đã tạo, chưa giao hãng',
        ),
      ],
    );
  }

  // --- Cần xử lý ---------------------------------------------------------------------

  Widget _buildAlerts() {
    final sources = <(String, _Slot<Object?>)>[
      ('số liệu xưởng', _kpis),
      ('SLA', _sla),
      ('tồn phôi', _stock),
      ('tracking', _slowTracking),
      ('việc tắc', _attention),
    ];
    // Hiện dần: nguồn nào về trước hiện ô của nguồn đó, nguồn đang tải giữ chỗ bằng shimmer.
    final pending = sources.where((s) => s.$2.loading).length;
    final alerts = buildHomeAlerts(
      kpis: _kpis.value,
      sla: _sla.value,
      stock: _stock.value,
      slowTracking: _slowTracking.value,
      attention: _attention.value,
    );
    final failed = [
      for (final (name, slot) in sources)
        if (!slot.loading && slot.value == null) name,
    ];
    if (alerts.isEmpty && pending > 0) {
      return const _KpiGrid.skeleton(skeletonCount: 4);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Cùng lưới với "Xưởng lúc này"; số tô màu theo mức độ, mục bằng 0 đã bị bỏ.
        if (alerts.isNotEmpty)
          _KpiGrid(
            tiles: [
              for (final a in alerts)
                _KpiTile(
                  label: a.title,
                  value: formatThousands(a.count),
                  unit: a.unit,
                  sub: a.detail,
                  accent: _severityColor(a.severity),
                ),
              // Lưới lẻ thì lấp ô trống bằng số đơn còn đúng hạn — mặt "ổn" của SLA.
              if (alerts.length.isOdd)
                if (_sla.value case final sla?)
                  _KpiTile(
                    label: 'Đúng hạn SLA',
                    value: formatThousands(sla.level0Count),
                    unit: 'đơn',
                    sub: switch (onTimePercent(sla)) {
                      final p? =>
                        '$p% của ${formatThousands(sla.totalOpenOrders)} đơn đang SX',
                      null => 'Chưa có đơn đang sản xuất',
                    },
                    accent: OrderStatusStage.done.color,
                  ),
            ],
          ),
        if (alerts.isNotEmpty && pending > 0)
          const _KpiGrid.skeleton(skeletonCount: 2),
        if (alerts.isEmpty && pending == 0 && failed.isEmpty) const _AllClear(),
        if (failed.isNotEmpty)
          _ErrorLine(
            message: 'Chưa tải được: ${failed.join(', ')}',
            onRetry: _reload,
          ),
      ],
    );
  }

  // --- Phôi cần nhập ----------------------------------------------------------------

  /// Phôi hết tồn thiếu nhiều nhất. Không có phôi thiếu (hoặc chưa tải được) thì ẩn cả
  /// khối — ô "Hết tồn phôi" ở trên đã báo lỗi/tổng.
  List<Widget> _buildShortages() {
    if (_stock.loading) {
      return [
        const _SectionTitle('Phôi cần nhập'),
        SkeletonList(count: 3, rowBuilder: (_, i) => SkeletonRow(index: i)),
      ];
    }
    final stock = _stock.value;
    if (stock == null) return const [];
    final rows = topShortages(stock);
    if (rows.isEmpty) return const [];
    final more = stock.outOfStock.blanks - rows.length;
    return [
      const _SectionTitle('Phôi cần nhập'),
      for (var i = 0; i < rows.length; i++) ...[
        if (i > 0) const Divider(height: 1, indent: 16),
        _ShortageRow(row: rows[i]),
      ],
      if (more > 0) _MoreLine(text: 'và $more phôi khác'),
    ];
  }

  // --- Đơn nhận 7 ngày ---------------------------------------------------------------

  Widget _buildDaily() {
    final d = _daily.value;
    if (_daily.loading) return const _DailyChart.skeleton();
    if (d == null) return _ErrorLine(message: _daily.error, onRetry: _reload);
    return _DailyChart(data: d);
  }
}

// =====================================================================================
// Khối dựng
// =====================================================================================

/// Tiêu đề khối: chữ hoa nhỏ màu xám, cùng kiểu tiêu đề mục ở sheet chi tiết/bộ lọc.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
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

class _KpiTile {
  const _KpiTile({
    required this.label,
    required this.value,
    required this.sub,
    this.unit,
    this.accent,
  });

  final String label;
  final String value;
  final String? unit;
  final String sub;

  /// Màu mức độ (ô "Cần xử lý"): chấm trước nhãn + màu số. `null` = ô thường.
  final Color? accent;
}

/// Lưới 2 cột kẻ mảnh như bảng (không dùng card): số to, nhãn và dòng phụ nhỏ.
class _KpiGrid extends StatelessWidget {
  const _KpiGrid({required this.tiles}) : _skeleton = false, skeletonCount = 0;

  const _KpiGrid.skeleton({this.skeletonCount = 6})
    : tiles = const [],
      _skeleton = true;

  final List<_KpiTile> tiles;
  final bool _skeleton;
  final int skeletonCount;

  static const _line = BorderSide(color: Color(0xFFE6E6E6));

  @override
  Widget build(BuildContext context) {
    final count = _skeleton ? skeletonCount : tiles.length;
    final rows = (count / 2).ceil();
    final grid = Column(
      children: [
        for (var r = 0; r < rows; r++)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var c = 0; c < 2; c++)
                  Expanded(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        border: Border(
                          top: _line,
                          right: c == 0 ? _line : BorderSide.none,
                          bottom: r == rows - 1 ? _line : BorderSide.none,
                        ),
                      ),
                      child: r * 2 + c < count
                          ? (_skeleton
                                ? const _KpiSkeletonCell()
                                : _KpiCell(tile: tiles[r * 2 + c]))
                          : const SizedBox.shrink(),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
    return _skeleton ? Shimmer(child: grid) : grid;
  }
}

class _KpiCell extends StatelessWidget {
  const _KpiCell({required this.tile});

  final _KpiTile tile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = scheme.onSurface.withValues(alpha: 0.55);
    final accent = tile.accent;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (accent != null) ...[
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: accent,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
              ],
              Expanded(
                child: Text(
                  tile.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(color: muted),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: tile.value,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: accent,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                if (tile.unit != null)
                  TextSpan(
                    text: ' ${tile.unit}',
                    style: theme.textTheme.labelMedium?.copyWith(color: muted),
                  ),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            tile.sub,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(color: muted),
          ),
        ],
      ),
    );
  }
}

class _KpiSkeletonCell extends StatelessWidget {
  const _KpiSkeletonCell();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 14, 12, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonBox(width: 70, height: 11),
          SizedBox(height: 8),
          SkeletonBox(width: 56, height: 20),
          SizedBox(height: 8),
          SkeletonBox(width: 96, height: 10),
        ],
      ),
    );
  }
}

Color _severityColor(AlertSeverity s) => switch (s) {
  AlertSeverity.danger => OrderStatusStage.reversed.color,
  AlertSeverity.warning => OrderStatusStage.attention.color,
  AlertSeverity.info => OrderStatusStage.idle.color,
};

class _AllClear extends StatelessWidget {
  const _AllClear();

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurface
        .withValues(alpha: 0.6);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(
            Icons.check_circle_rounded,
            size: 18,
            color: OrderStatusStage.done.color,
          ),
          const SizedBox(width: 10),
          Text('Không có việc tồn đọng', style: TextStyle(color: muted)),
        ],
      ),
    );
  }
}

/// Biểu đồ cột 7 ngày: tổng + trung bình ở trên, mỗi cột ghi số đơn, dưới là thứ.
class _DailyChart extends StatelessWidget {
  const _DailyChart({required DashboardOrdersDaily this.data})
    : _skeleton = false;

  const _DailyChart.skeleton() : data = null, _skeleton = true;

  final DashboardOrdersDaily? data;
  final bool _skeleton;

  static const _barArea = 64.0;

  @override
  Widget build(BuildContext context) {
    if (_skeleton) {
      return Shimmer(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SkeletonBox(width: 120, height: 20),
              const SizedBox(height: 14),
              SizedBox(
                height: _barArea + 18,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final f in const [.4, .7, .5, .9, .6, .8, .3])
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: SkeletonBox(height: _barArea * f),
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

    final d = data!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = scheme.onSurface.withValues(alpha: 0.55);
    final values = [for (final p in d.series) p.orders];
    final fractions = barFractions(values);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: formatThousands(d.total),
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(
                  text:
                      ' đơn · TB ${d.average.toStringAsFixed(1)}/ngày'
                      '${d.totalCancelled > 0 ? ' · ${d.totalCancelled} huỷ' : ''}',
                  style: theme.textTheme.labelMedium?.copyWith(color: muted),
                ),
              ],
            ),
          ),
          if (d.series.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              'Hôm nay ${formatThousands(d.series.last.orders)} đơn · '
              '${formatThousands(d.series.last.items)} chiếc',
              style: theme.textTheme.labelMedium?.copyWith(
                color: scheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < d.series.length; i++)
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        values[i] == 0 ? '' : formatThousands(values[i]),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: muted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Container(
                          // Ngày không có đơn vẫn có vạch mảnh để thấy trục.
                          height: (fractions[i] * _barArea).clamp(
                            2.0,
                            _barArea,
                          ),
                          decoration: BoxDecoration(
                            // Hôm nay (cột cuối) đậm, các ngày trước nhạt hơn.
                            color: i == d.series.length - 1
                                ? scheme.primary
                                : scheme.primary.withValues(alpha: 0.25),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(3),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        i == d.series.length - 1
                            ? 'Nay'
                            : weekdayShort(d.series[i].date),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: i == d.series.length - 1
                              ? scheme.onSurface
                              : muted,
                          fontWeight: i == d.series.length - 1
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Một phôi thiếu: tên (SKU) · đơn bị ảnh hưởng | số chiếc thiếu (đỏ).
class _ShortageRow extends StatelessWidget {
  const _ShortageRow({required this.row});

  final DashboardStockAlertRow row;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.55);
    final danger = OrderStatusStage.reversed.color;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  row.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  [
                    if (row.sku case final sku? when sku.isNotEmpty) sku,
                    'tồn ${formatThousands(row.available)}',
                    '${formatThousands(row.orders)} đơn chờ',
                  ].join(' · '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(color: muted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'thiếu ',
                  style: theme.textTheme.labelSmall?.copyWith(color: muted),
                ),
                TextSpan(
                  text: formatThousands(row.shortage),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: danger,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MoreLine extends StatelessWidget {
  const _MoreLine({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 4),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
        ),
      ),
    );
  }
}

/// Dòng lỗi gọn trong một khối, kèm nút thử lại.
class _ErrorLine extends StatelessWidget {
  const _ErrorLine({required this.message, required this.onRetry});

  final String? message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, size: 16, color: scheme.error),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message ?? 'Không tải được số liệu',
              style: TextStyle(color: scheme.error, fontSize: 13),
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Thử lại')),
        ],
      ),
    );
  }
}
