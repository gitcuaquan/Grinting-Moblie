// Port từ shared/types/dashboard.ts.

import 'package:json_annotation/json_annotation.dart';

part 'dashboard.g.dart';

/// Màn Tổng Quan — số liệu chính (hàng 1). Toàn bộ là **số đếm tức thời** của xưởng đang
/// chọn, không nhận khoảng ngày.
@JsonSerializable()
class DashboardKpis {
  const DashboardKpis({
    required this.pendingItems,
    required this.pendingOrders,
    required this.unitsOnLine,
    required this.unitsRunning,
    required this.machinesRunning,
    required this.machinesTotal,
    required this.qcWaiting,
    required this.packReadyOrders,
    required this.gatheringOrders,
    required this.shipmentsUnsent,
    required this.slowOrders,
    required this.slowOrderDays,
  });

  factory DashboardKpis.fromJson(Map<String, dynamic> json) =>
      _$DashboardKpisFromJson(json);

  /// Dòng đơn chờ duyệt sản xuất (`pending`, không bị giữ lại).
  final int pendingItems;

  /// Số đơn chứa các dòng chờ duyệt.
  final int pendingOrders;

  /// Chiếc đã xuất phôi, đang trên chuyền.
  final int unitsOnLine;

  /// Trong số chiếc trên chuyền, bao nhiêu chiếc đang có bước chạy dở.
  final int unitsRunning;

  /// Máy đang có bước chạy.
  final int machinesRunning;

  /// Tổng máy đang hoạt động.
  final int machinesTotal;

  /// Chiếc xong sản xuất chờ kiểm.
  final int qcWaiting;

  /// Đơn đã đủ mọi chiếc đạt kiểm, chờ đóng gói (tab "Chờ đóng gói" của `/shipments`).
  final int packReadyOrders;

  /// Đơn mới đạt một phần, còn đang gom (tab "Đang gom đủ").
  final int gatheringOrders;

  /// Vận đơn đã tạo chưa bàn giao.
  final int shipmentsUnsent;

  /// Đơn còn mở quá [slowOrderDays] ngày kể từ lúc tạo.
  final int slowOrders;
  final int slowOrderDays;

  Map<String, dynamic> toJson() => _$DashboardKpisToJson(this);
}

/// Loại việc đang tắc ở khối "Cần xử lý". FE tra nhãn, icon, đường dẫn theo khoá này.
@JsonEnum(alwaysCreate: true)
enum DashboardAttentionKey {
  @JsonValue('missing_design')
  missingDesign,
  @JsonValue('stalled_units')
  stalledUnits,
  @JsonValue('qc_failed')
  qcFailed,
  @JsonValue('draft_documents')
  draftDocuments,
  @JsonValue('blank_shortage')
  blankShortage,
  @JsonValue('material_negative')
  materialNegative,
  @JsonValue('product_no_position')
  productNoPosition,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class DashboardAttentionSample {
  const DashboardAttentionSample({required this.id, required this.label});

  factory DashboardAttentionSample.fromJson(Map<String, dynamic> json) =>
      _$DashboardAttentionSampleFromJson(json);

  final String id;
  final String label;

  Map<String, dynamic> toJson() => _$DashboardAttentionSampleToJson(this);
}

@JsonSerializable()
class DashboardAttentionItem {
  const DashboardAttentionItem({
    required this.key,
    required this.count,
    required this.samples,
  });

  factory DashboardAttentionItem.fromJson(Map<String, dynamic> json) =>
      _$DashboardAttentionItemFromJson(json);

  @JsonKey(unknownEnumValue: DashboardAttentionKey.unknown)
  final DashboardAttentionKey key;
  final int count;

  /// Vài mục đầu để người xem biết ngay là cái nào (mã đơn, mã chiếc, tên phôi…).
  final List<DashboardAttentionSample> samples;

  Map<String, dynamic> toJson() => _$DashboardAttentionItemToJson(this);
}

@JsonSerializable()
class DashboardAttention {
  const DashboardAttention({required this.items, required this.stalledHours});

  factory DashboardAttention.fromJson(Map<String, dynamic> json) =>
      _$DashboardAttentionFromJson(json);

  final List<DashboardAttentionItem> items;

  /// Ngưỡng giờ để coi một chiếc trên chuyền là "đứng lâu".
  final double stalledHours;

  Map<String, dynamic> toJson() => _$DashboardAttentionToJson(this);
}

/// Khoảng biểu đồ "Đơn nhận theo ngày" (ngày): 7 | 30 | 90. Giá trị JSON là số ([value]).
@JsonEnum(alwaysCreate: true, valueField: 'value')
enum DashboardOrdersDailyRange {
  d7(7),
  d30(30),
  d90(90),
  unknown(-1);

  const DashboardOrdersDailyRange(this.value);

  final int value;
}

@JsonSerializable()
class DashboardOrdersDailyPoint {
  const DashboardOrdersDailyPoint({
    required this.date,
    required this.orders,
    required this.items,
    required this.cancelled,
  });

  factory DashboardOrdersDailyPoint.fromJson(Map<String, dynamic> json) =>
      _$DashboardOrdersDailyPointFromJson(json);

  /// Ngày theo giờ xưởng, `YYYY-MM-DD`.
  final String date;

  /// Đơn tạo trong ngày (chưa xoá), GỒM cả đơn đang huỷ.
  final int orders;

  /// Tổng số chiếc (quantity) của các dòng đơn còn sống thuộc các đơn đó.
  final int items;

  /// Trong [orders], số đơn hiện đang ở trạng thái huỷ.
  final int cancelled;

  Map<String, dynamic> toJson() => _$DashboardOrdersDailyPointToJson(this);
}

/// `data` của `GET /api/v1/dashboard?view=orders-daily&days=7|30|90`.
@JsonSerializable()
class DashboardOrdersDaily {
  const DashboardOrdersDaily({
    required this.days,
    required this.timeZone,
    required this.from,
    required this.to,
    required this.total,
    required this.average,
    required this.totalCancelled,
    required this.series,
  });

  factory DashboardOrdersDaily.fromJson(Map<String, dynamic> json) =>
      _$DashboardOrdersDailyFromJson(json);

  @JsonKey(unknownEnumValue: DashboardOrdersDailyRange.unknown)
  final DashboardOrdersDailyRange days;

  /// `workshops.time_zone` — ngày được gộp theo múi giờ này, không theo UTC.
  final String timeZone;

  /// Ngày đầu kỳ theo giờ xưởng.
  final String from;

  /// Ngày cuối kỳ theo giờ xưởng (= hôm nay).
  final String to;
  final int total;

  /// total / days, 1 chữ số thập phân.
  final double average;
  final int totalCancelled;

  /// Đủ `days` phần tử, tăng dần theo ngày; ngày không có đơn = 0.
  final List<DashboardOrdersDailyPoint> series;

  Map<String, dynamic> toJson() => _$DashboardOrdersDailyToJson(this);
}

@JsonSerializable()
class DashboardStockAlertSummary {
  const DashboardStockAlertSummary({
    required this.blanks,
    required this.orders,
    required this.items,
  });

  factory DashboardStockAlertSummary.fromJson(Map<String, dynamic> json) =>
      _$DashboardStockAlertSummaryFromJson(json);

  /// Số phôi (biến thể) ở mức này.
  final int blanks;

  /// Số đơn KHÁC NHAU bị ảnh hưởng.
  final int orders;

  /// Tổng số chiếc đang cần của các phôi ở mức này.
  final int items;

  Map<String, dynamic> toJson() => _$DashboardStockAlertSummaryToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum DashboardStockAlertLevel {
  out,
  low,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class DashboardStockAlertRowSampleOrder {
  const DashboardStockAlertRowSampleOrder({
    required this.id,
    required this.code,
  });

  factory DashboardStockAlertRowSampleOrder.fromJson(
    Map<String, dynamic> json,
  ) => _$DashboardStockAlertRowSampleOrderFromJson(json);

  final String id;
  final String code;

  Map<String, dynamic> toJson() =>
      _$DashboardStockAlertRowSampleOrderToJson(this);
}

@JsonSerializable()
class DashboardStockAlertRow {
  const DashboardStockAlertRow({
    required this.productVariantId,
    this.sku,
    required this.name,
    required this.available,
    required this.needed,
    required this.remaining,
    required this.shortage,
    required this.orders,
    required this.sampleOrders,
    required this.level,
    required this.stockUrl,
  });

  factory DashboardStockAlertRow.fromJson(Map<String, dynamic> json) =>
      _$DashboardStockAlertRowFromJson(json);

  final String productVariantId;
  final String? sku;
  final String name;

  /// Tồn KHẢ DỤNG của Kho (số dư − giữ chỗ); có thể âm khi giữ chỗ vượt số dư.
  final int available;

  /// Số chiếc các dòng đơn đang cần phôi mà CHƯA được giữ chỗ (pending / picked, không bị giữ).
  final int needed;

  /// Còn dư = max(available − needed, 0) — không bao giờ âm.
  final int remaining;

  /// Số chiếc thiếu = max(needed − available, 0); > 0 khi level = `out`.
  final int shortage;

  /// Số đơn khác nhau bị ảnh hưởng.
  final int orders;

  /// Tối đa 5 đơn, đơn cũ nhất trước — mở `/orders/{id}`.
  final List<DashboardStockAlertRowSampleOrder> sampleOrders;

  /// `out`: needed > available; `low`: còn dư sau khi giao ≤ ngưỡng.
  @JsonKey(unknownEnumValue: DashboardStockAlertLevel.unknown)
  final DashboardStockAlertLevel level;

  /// Trang Tồn kho lọc theo SKU: `/warehouse?keyword=<SKU>` (quyền Inventory.View).
  final String stockUrl;

  Map<String, dynamic> toJson() => _$DashboardStockAlertRowToJson(this);
}

/// `data` của `GET /api/v1/dashboard?view=stock-alerts`.
@JsonSerializable()
class DashboardStockAlerts {
  const DashboardStockAlerts({
    required this.threshold,
    required this.outOfStock,
    required this.lowStock,
    required this.rows,
    required this.truncated,
  });

  factory DashboardStockAlerts.fromJson(Map<String, dynamic> json) =>
      _$DashboardStockAlertsFromJson(json);

  /// N: phôi "sắp hết" khi tồn − đang cần ≤ N.
  final int threshold;
  final DashboardStockAlertSummary outOfStock;
  final DashboardStockAlertSummary lowStock;

  /// Hết tồn trước, rồi nhiều đơn trước, tối đa 50.
  final List<DashboardStockAlertRow> rows;

  /// `true` khi có hơn 50 dòng.
  final bool truncated;

  Map<String, dynamic> toJson() => _$DashboardStockAlertsToJson(this);
}
