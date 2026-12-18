import '../../data/models/carrier_tracking.dart';
import '../../data/models/dashboard.dart';
import '../../data/models/production_sla.dart';

/// Mức nghiêm trọng của một việc cần xử lý — quyết định màu chấm và thứ tự hiển thị.
enum AlertSeverity { info, warning, danger }

/// Loại việc cần xử lý trên Trang chủ.
enum HomeAlertKind {
  lateProduction,
  outOfStock,
  lowStock,
  slowTracking,
  staleOrders,
  missingDesign,
  stalledUnits,
  reworkWaiting,
  materialNegative,
  draftDocuments,
  productNoPosition,
}

typedef _AttentionSpec = ({
  HomeAlertKind kind,
  String title,
  String unit,
  AlertSeverity severity,
});

/// Cách hiện từng loại việc tắc của `view=attention`. Khoá không có ở đây thì bỏ:
/// `blank_shortage` trùng ô "Hết tồn phôi" (lấy từ `view=stock-alerts`, chi tiết hơn).
const _attentionSpecs = <DashboardAttentionKey, _AttentionSpec>{
  DashboardAttentionKey.missingDesign: (
    kind: HomeAlertKind.missingDesign,
    title: 'Thiếu thiết kế',
    unit: 'đơn',
    severity: AlertSeverity.warning,
  ),
  DashboardAttentionKey.stalledUnits: (
    kind: HomeAlertKind.stalledUnits,
    title: 'Chiếc đứng lâu',
    unit: 'chiếc',
    severity: AlertSeverity.warning,
  ),
  DashboardAttentionKey.qcFailed: (
    kind: HomeAlertKind.reworkWaiting,
    title: 'Làm lại chờ phôi',
    unit: 'chiếc',
    severity: AlertSeverity.warning,
  ),
  DashboardAttentionKey.materialNegative: (
    kind: HomeAlertKind.materialNegative,
    title: 'Vật tư âm kho',
    unit: 'vật tư',
    severity: AlertSeverity.danger,
  ),
  DashboardAttentionKey.draftDocuments: (
    kind: HomeAlertKind.draftDocuments,
    title: 'Phiếu kho nháp',
    unit: 'phiếu',
    severity: AlertSeverity.info,
  ),
  DashboardAttentionKey.productNoPosition: (
    kind: HomeAlertKind.productNoPosition,
    title: 'Phôi chưa khai vị trí',
    unit: 'phôi',
    severity: AlertSeverity.info,
  ),
};

/// Tối đa [max] mẫu đầu, phần còn lại thành "+n": "A, B +3". Không có mẫu → "".
String sampleSummary(List<String> labels, int total, {int max = 2}) {
  final shown = labels.take(max).toList();
  if (shown.isEmpty) return '';
  final rest = total - shown.length;
  return rest > 0 ? '${shown.join(', ')} +$rest' : shown.join(', ');
}

/// Một dòng "Cần xử lý": [count] là số chính hiện bên phải, [detail] là dòng phụ.
class HomeAlert {
  const HomeAlert({
    required this.kind,
    required this.title,
    required this.count,
    required this.unit,
    required this.detail,
    required this.severity,
    this.slaLevels = const [],
  });

  final HomeAlertKind kind;
  final String title;
  final int count;

  /// Đơn vị của [count]: "đơn", "tracking"…
  final String unit;
  final String detail;
  final AlertSeverity severity;

  /// Chỉ với [HomeAlertKind.lateProduction]: số đơn theo mức 1..4 (đúng 4 phần tử).
  final List<int> slaLevels;
}

/// Số đơn chậm theo mức SLA 1..4.
List<int> slaLevelCounts(ProductionSlaSummary s) => [
  s.level1Count,
  s.level2Count,
  s.level3Count,
  s.level4Count,
];

/// Tên mức SLA 1..4 (theo BE).
const slaLevelNames = [
  'Cảnh báo sớm',
  'Chậm cần đốc',
  'Quá hạn SLA',
  'Nghiêm trọng',
];

/// Dòng phụ của ô "Chậm sản xuất" — không lặp lại tổng:
/// một mức → "Mức 4 · Nghiêm trọng"; nhiều mức → "M1 6 · M3 5 · M4 3"; không có → "".
String slaBreakdown(ProductionSlaSummary s) {
  final counts = slaLevelCounts(s);
  final levels = [
    for (var l = 1; l <= 4; l++)
      if (counts[l - 1] > 0) l,
  ];
  if (levels.isEmpty) return '';
  if (levels.length == 1) {
    final l = levels.single;
    return 'Mức $l · ${slaLevelNames[l - 1]}';
  }
  return levels.map((l) => 'M$l ${counts[l - 1]}').join(' · ');
}

/// Phần trăm đơn đang sản xuất còn đúng hạn (mức 0), làm tròn; không có đơn mở → `null`.
int? onTimePercent(ProductionSlaSummary s) {
  if (s.totalOpenOrders <= 0) return null;
  final onTime = s.level0Count.clamp(0, s.totalOpenOrders);
  return (onTime * 100 / s.totalOpenOrders).round();
}

/// Mức SLA cao nhất có đơn (1..4), `null` khi không có đơn chậm.
int? slaTopLevel(ProductionSlaSummary s) {
  final counts = slaLevelCounts(s);
  for (var level = 4; level >= 1; level--) {
    if (counts[level - 1] > 0) return level;
  }
  return null;
}

/// Gom các nguồn số liệu thành danh sách việc cần xử lý: **bỏ mục bằng 0**, xếp nặng trước
/// (cùng mức thì số lớn trước, rồi theo thứ tự [HomeAlertKind]). Nguồn `null` (chưa tải
/// được) thì bỏ qua.
List<HomeAlert> buildHomeAlerts({
  DashboardKpis? kpis,
  ProductionSlaSummary? sla,
  DashboardStockAlerts? stock,
  SlowArrivalSummary? slowTracking,
  DashboardAttention? attention,
}) {
  final alerts = <HomeAlert>[
    for (final item in attention?.items ?? const <DashboardAttentionItem>[])
      if (_attentionSpecs[item.key] case final spec? when item.count > 0)
        HomeAlert(
          kind: spec.kind,
          title: spec.title,
          count: item.count,
          unit: spec.unit,
          detail: item.key == DashboardAttentionKey.stalledUnits
              ? 'Không chạy quá ${attention!.stalledHours.round()} giờ'
              : sampleSummary([
                  for (final s in item.samples) s.label,
                ], item.count),
          severity: spec.severity,
        ),
    if (sla != null && sla.totalLateOrders > 0)
      HomeAlert(
        kind: HomeAlertKind.lateProduction,
        title: 'Chậm sản xuất',
        count: sla.totalLateOrders,
        unit: 'đơn',
        detail: slaBreakdown(sla),
        // Mức 3–4 là quá hạn SLA.
        severity: (slaTopLevel(sla) ?? 0) >= 3
            ? AlertSeverity.danger
            : AlertSeverity.warning,
        slaLevels: slaLevelCounts(sla),
      ),
    if (stock != null && stock.outOfStock.orders > 0)
      HomeAlert(
        kind: HomeAlertKind.outOfStock,
        title: 'Hết tồn phôi',
        count: stock.outOfStock.orders,
        unit: 'đơn',
        detail:
            '${stock.outOfStock.blanks} phôi · thiếu ${stock.outOfStock.items} chiếc',
        severity: AlertSeverity.danger,
      ),
    if (stock != null && stock.lowStock.orders > 0)
      HomeAlert(
        kind: HomeAlertKind.lowStock,
        title: 'Sắp hết phôi',
        count: stock.lowStock.orders,
        unit: 'đơn',
        detail: '${stock.lowStock.blanks} phôi còn ≤ ${stock.threshold}',
        severity: AlertSeverity.warning,
      ),
    if (slowTracking != null && slowTracking.total > 0)
      HomeAlert(
        kind: HomeAlertKind.slowTracking,
        title: 'Tracking chậm',
        count: slowTracking.total,
        unit: 'tracking',
        detail: [
          'Quá ${slowTracking.thresholdDays} ngày',
          if (slowTracking.oldestDays case final oldest?)
            'lâu nhất ${oldest.round()}',
        ].join(' · '),
        severity: AlertSeverity.warning,
      ),
    if (kpis != null && kpis.slowOrders > 0)
      HomeAlert(
        kind: HomeAlertKind.staleOrders,
        title: 'Mở quá ${kpis.slowOrderDays} ngày',
        count: kpis.slowOrders,
        unit: 'đơn',
        detail: 'Chưa xong kể từ lúc tạo',
        severity: AlertSeverity.info,
      ),
  ];
  alerts.sort((a, b) {
    final bySeverity = b.severity.index.compareTo(a.severity.index);
    if (bySeverity != 0) return bySeverity;
    final byCount = b.count.compareTo(a.count);
    if (byCount != 0) return byCount;
    return a.kind.index.compareTo(b.kind.index);
  });
  return alerts;
}

/// Phôi hết tồn thiếu nhiều nhất trước (cùng số thiếu thì nhiều đơn hơn trước), tối đa
/// [limit] dòng.
List<DashboardStockAlertRow> topShortages(
  DashboardStockAlerts stock, {
  int limit = 4,
}) {
  final rows = [
    for (final r in stock.rows)
      if (r.level == DashboardStockAlertLevel.out && r.shortage > 0) r,
  ];
  rows.sort((a, b) {
    final byShortage = b.shortage.compareTo(a.shortage);
    return byShortage != 0 ? byShortage : b.orders.compareTo(a.orders);
  });
  return rows.take(limit).toList();
}

/// Tỉ lệ chiều cao cột (0..1) theo ngày lớn nhất; cả kỳ bằng 0 thì toàn 0.
List<double> barFractions(List<int> values) {
  if (values.isEmpty) return const [];
  final max = values.reduce((a, b) => a > b ? a : b);
  if (max <= 0) return List.filled(values.length, 0);
  return [for (final v in values) v <= 0 ? 0 : v / max];
}

/// "T2".."T7", "CN" từ ngày `YYYY-MM-DD`; chuỗi sai định dạng → chuỗi rỗng.
String weekdayShort(String isoDate) {
  final date = DateTime.tryParse(isoDate);
  if (date == null) return '';
  return date.weekday == DateTime.sunday ? 'CN' : 'T${date.weekday + 1}';
}
