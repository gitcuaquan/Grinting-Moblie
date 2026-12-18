// Port từ shared/types/carrierTracking.ts, kèm `TrackingScreenQuery` và hằng
// `CARRIER_TRACKING_REFRESH_LIMIT` của app/utils/carrierTracking.ts.
//
// Màn theo dõi tracking (giai đoạn 1: HPW + KL): trạng thái vận chuyển lấy từ API hãng bằng mã
// nội bộ của hãng (`order_carrier_dispatches.external_reference`), cache ở bảng
// `order_carrier_trackings`.

import 'package:json_annotation/json_annotation.dart';

part 'carrier_tracking.g.dart';

/// Giới hạn số đơn mỗi lần "Làm mới đã chọn" — khớp giới hạn của API refresh.
const carrierTrackingRefreshLimit = 50;

/// Trạng thái chuẩn hoá. Giá trị lạ của hãng → `unknown` (chuỗi gốc vẫn ở `carrierStatus`).
///
/// `unknown` là giá trị thật của BE, đồng thời làm giá trị dự phòng khi parse gặp giá trị mới.
@JsonEnum(alwaysCreate: true)
enum CarrierTrackingStatus {
  @JsonValue('label_created')
  labelCreated,
  @JsonValue('in_warehouse')
  inWarehouse,
  @JsonValue('in_transit')
  inTransit,
  @JsonValue('out_for_delivery')
  outForDelivery,
  delivered,
  exception,
  unknown,
}

/// Trạng thái dùng để lọc/hiển thị: thêm `not_fetched` = chưa lấy từ hãng lần nào.
///
/// `unknown` là giá trị thật của BE, đồng thời làm giá trị dự phòng khi parse gặp giá trị mới.
@JsonEnum(alwaysCreate: true)
enum CarrierTrackingFilterStatus {
  @JsonValue('label_created')
  labelCreated,
  @JsonValue('in_warehouse')
  inWarehouse,
  @JsonValue('in_transit')
  inTransit,
  @JsonValue('out_for_delivery')
  outForDelivery,
  delivered,
  exception,
  unknown,
  @JsonValue('not_fetched')
  notFetched,
}

@JsonEnum(alwaysCreate: true)
enum CarrierTrackingAdapter {
  @JsonValue('HPW')
  hpw,
  @JsonValue('KL')
  kl,
  @JsonValue('__unknown__')
  unknown,
}

/// Trạng thái được phép ghi tay — mọi trạng thái chuẩn hoá trừ `unknown`.
@JsonEnum(alwaysCreate: true)
enum CarrierTrackingManualStatus {
  @JsonValue('label_created')
  labelCreated,
  @JsonValue('in_warehouse')
  inWarehouse,
  @JsonValue('in_transit')
  inTransit,
  @JsonValue('out_for_delivery')
  outForDelivery,
  delivered,
  exception,
}

@JsonEnum(alwaysCreate: true)
enum CarrierTrackingWeightUnit {
  kg,
  g,
  lb,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum CarrierTrackingDimensionUnit {
  cm,
  @JsonValue('in')
  inch,
  @JsonValue('__unknown__')
  unknown,
}

/// Thông tin lần ghi tay đang khoá trạng thái của một tracking.
@JsonSerializable()
class CarrierTrackingManualInfo {
  const CarrierTrackingManualInfo({
    required this.at,
    this.byName,
    this.note,
    this.carrierStatus,
  });

  factory CarrierTrackingManualInfo.fromJson(Map<String, dynamic> json) =>
      _$CarrierTrackingManualInfoFromJson(json);

  final String at;
  final String? byName;
  final String? note;

  /// Trạng thái hãng trả ở lần lấy thành công gần nhất; null = chưa lấy được từ hãng.
  @JsonKey(unknownEnumValue: CarrierTrackingStatus.unknown)
  final CarrierTrackingStatus? carrierStatus;

  Map<String, dynamic> toJson() => _$CarrierTrackingManualInfoToJson(this);
}

@JsonSerializable()
class CarrierTrackingEvent {
  const CarrierTrackingEvent({
    this.description,
    this.at,
    this.atRaw,
    this.location,
  });

  factory CarrierTrackingEvent.fromJson(Map<String, dynamic> json) =>
      _$CarrierTrackingEventFromJson(json);

  final String? description;

  /// ISO 8601 có offset; null khi hãng không cho biết múi giờ chắc chắn (xem [atRaw]).
  final String? at;

  /// Chuỗi thời gian gốc của hãng (VD HPW "2026-11-19 23:35:03" không có múi giờ).
  final String? atRaw;
  final String? location;

  Map<String, dynamic> toJson() => _$CarrierTrackingEventToJson(this);
}

/// Số cân/đo lúc hãng nhận hàng, theo đơn vị hãng trả.
@JsonSerializable()
class CarrierTrackingCheckin {
  const CarrierTrackingCheckin({
    this.grossWeight,
    this.volumeWeight,
    this.chargeableWeight,
    this.weightUnit,
    this.length,
    this.width,
    this.height,
    this.dimensionUnit,
    this.checkedInAt,
  });

  factory CarrierTrackingCheckin.fromJson(Map<String, dynamic> json) =>
      _$CarrierTrackingCheckinFromJson(json);

  final double? grossWeight;
  final double? volumeWeight;
  final double? chargeableWeight;
  @JsonKey(unknownEnumValue: CarrierTrackingWeightUnit.unknown)
  final CarrierTrackingWeightUnit? weightUnit;
  final double? length;
  final double? width;
  final double? height;
  @JsonKey(unknownEnumValue: CarrierTrackingDimensionUnit.unknown)
  final CarrierTrackingDimensionUnit? dimensionUnit;
  final String? checkedInAt;

  Map<String, dynamic> toJson() => _$CarrierTrackingCheckinToJson(this);
}

/// Kết quả chuẩn hoá một lần gọi API hãng. Mốc thời gian là ISO có offset hoặc null.
@JsonSerializable()
class CarrierTrackingSnapshot {
  const CarrierTrackingSnapshot({
    this.carrierStatus,
    required this.status,
    this.trackingNumber,
    required this.events,
    this.checkin,
    this.labelUrl,
    this.labelCreatedAt,
    this.inTransitAt,
    this.deliveredAt,
    this.destinationArrivedAt,
  });

  factory CarrierTrackingSnapshot.fromJson(Map<String, dynamic> json) =>
      _$CarrierTrackingSnapshotFromJson(json);

  final String? carrierStatus;
  @JsonKey(unknownEnumValue: CarrierTrackingStatus.unknown)
  final CarrierTrackingStatus status;
  final String? trackingNumber;

  /// Mới nhất trước.
  final List<CarrierTrackingEvent> events;
  final CarrierTrackingCheckin? checkin;
  final String? labelUrl;

  /// Mốc tạo tracking theo hãng (HPW "Shipping Label Created", KL `date_created`).
  final String? labelCreatedAt;

  /// Lần ĐẦU có event vận chuyển.
  final String? inTransitAt;
  final String? deliveredAt;

  /// Tới nước đích (ship_country của đơn): event sớm nhất sau in transit ở nước đích.
  /// Không xác định → null.
  final String? destinationArrivedAt;

  Map<String, dynamic> toJson() => _$CarrierTrackingSnapshotToJson(this);
}

/// Một dòng của `GET /api/v1/shipping/tracking`.
@JsonSerializable()
class CarrierTrackingListItem {
  const CarrierTrackingListItem({
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.carrierId,
    required this.carrierName,
    required this.adapterKey,
    this.serviceName,
    this.trackingNumber,
    required this.externalReference,
    required this.labelCreatedAt,
    this.inTransitAt,
    this.deliveredAt,
    this.transitDays,
    this.destinationCountry,
    this.destinationArrivedAt,
    this.vnToDestDays,
    this.daysSinceTransit,
    required this.isSlowArrival,
    required this.daysSinceLabel,
    required this.isSlow,
    required this.status,
    this.manual,
    this.carrierStatus,
    this.lastEvent,
    this.checkin,
    this.fetchedAt,
    this.lastAttemptAt,
    this.fetchError,
    this.nextFetchAt,
  });

  factory CarrierTrackingListItem.fromJson(Map<String, dynamic> json) =>
      _$CarrierTrackingListItemFromJson(json);

  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final String carrierId;
  final String carrierName;
  @JsonKey(unknownEnumValue: CarrierTrackingAdapter.unknown)
  final CarrierTrackingAdapter adapterKey;
  final String? serviceName;
  final String? trackingNumber;
  final String externalReference;

  /// Mốc tạo tracking từ hãng; chưa lấy thì là ngày mua label (`dispatch.requested_at`) — luôn có.
  final String labelCreatedAt;
  final String? inTransitAt;
  final String? deliveredAt;

  /// (deliveredAt ?? bây giờ) − inTransitAt, theo ngày, 1 chữ số thập phân; null khi chưa in transit.
  final double? transitDays;

  /// Nước giao hàng của đơn (ISO-2, VD "US", "CA", "GB"); null = đơn không có.
  final String? destinationCountry;

  /// Thời điểm tới nước đích; null = chưa tới / chưa xác định.
  final String? destinationArrivedAt;

  /// (destinationArrivedAt − inTransitAt) theo ngày, 1 chữ số thập phân — mốc VN = in_transit.
  final double? vnToDestDays;

  /// Ngày từ lúc rời VN (inTransitAt) tới bây giờ, 1 chữ số thập phân; null khi chưa rời VN.
  final double? daysSinceTransit;

  /// CHƯA TỚI NƯỚC ĐÍCH: rời VN quá `carrierTracking.slowArrivalDays` ngày, chưa có
  /// destinationArrivedAt, chưa giao.
  final bool isSlowArrival;

  /// Số ngày từ mốc tạo (labelCreatedAt) tới bây giờ, 1 chữ số thập phân.
  final double daysSinceLabel;

  /// Tracking CHẬM VẬN CHUYỂN theo ngưỡng hiện hành (`carrierTracking.slowTransitDays`) —
  /// cùng định nghĩa `slow=true`.
  final bool isSlow;
  @JsonKey(unknownEnumValue: CarrierTrackingFilterStatus.unknown)
  final CarrierTrackingFilterStatus status;

  /// Khác null = [status] do người dùng ghi tay, làm mới từ hãng không ghi đè.
  final CarrierTrackingManualInfo? manual;
  final String? carrierStatus;
  final CarrierTrackingEvent? lastEvent;
  final CarrierTrackingCheckin? checkin;

  /// Lần lấy THÀNH CÔNG gần nhất.
  final String? fetchedAt;
  final String? lastAttemptAt;

  /// Lỗi của lần thử gần nhất (đã che token); null khi lần gần nhất thành công.
  final String? fetchError;

  /// null = ngừng tự làm mới (đã giao).
  final String? nextFetchAt;

  Map<String, dynamic> toJson() => _$CarrierTrackingListItemToJson(this);
}

/// `GET /api/v1/shipping/tracking/{orderId}`.
@JsonSerializable()
class CarrierTrackingDetail extends CarrierTrackingListItem {
  const CarrierTrackingDetail({
    required super.orderId,
    required super.orderCode,
    super.orderNumber,
    required super.carrierId,
    required super.carrierName,
    required super.adapterKey,
    super.serviceName,
    super.trackingNumber,
    required super.externalReference,
    required super.labelCreatedAt,
    super.inTransitAt,
    super.deliveredAt,
    super.transitDays,
    super.destinationCountry,
    super.destinationArrivedAt,
    super.vnToDestDays,
    super.daysSinceTransit,
    required super.isSlowArrival,
    required super.daysSinceLabel,
    required super.isSlow,
    required super.status,
    super.manual,
    super.carrierStatus,
    super.lastEvent,
    super.checkin,
    super.fetchedAt,
    super.lastAttemptAt,
    super.fetchError,
    super.nextFetchAt,
    required this.events,
    this.labelUrl,
  });

  factory CarrierTrackingDetail.fromJson(Map<String, dynamic> json) =>
      _$CarrierTrackingDetailFromJson(json);

  /// Mới nhất trước.
  final List<CarrierTrackingEvent> events;

  /// Nhãn từ hãng nếu có, không thì `dispatch.label_url`.
  final String? labelUrl;

  @override
  Map<String, dynamic> toJson() => _$CarrierTrackingDetailToJson(this);
}

/// Kết quả làm mới một đơn trong [CarrierTrackingRefreshResult.results].
@JsonSerializable()
class CarrierTrackingRefreshResultItem {
  const CarrierTrackingRefreshResultItem({
    required this.orderId,
    required this.ok,
    this.error,
    this.item,
  });

  factory CarrierTrackingRefreshResultItem.fromJson(
    Map<String, dynamic> json,
  ) => _$CarrierTrackingRefreshResultItemFromJson(json);

  final String orderId;
  final bool ok;
  final String? error;
  final CarrierTrackingListItem? item;

  Map<String, dynamic> toJson() =>
      _$CarrierTrackingRefreshResultItemToJson(this);
}

/// `POST /api/v1/shipping/tracking/refresh`.
@JsonSerializable()
class CarrierTrackingRefreshResult {
  const CarrierTrackingRefreshResult({
    required this.results,
    required this.refreshed,
    required this.failed,
  });

  factory CarrierTrackingRefreshResult.fromJson(Map<String, dynamic> json) =>
      _$CarrierTrackingRefreshResultFromJson(json);

  final List<CarrierTrackingRefreshResultItem> results;
  final int refreshed;
  final int failed;

  Map<String, dynamic> toJson() => _$CarrierTrackingRefreshResultToJson(this);
}

/// `POST /api/v1/shipping/tracking/manual-status`. `skipped` = đơn không theo dõi được /
/// không có gì để bỏ ghi tay.
@JsonSerializable()
class CarrierTrackingManualStatusResult {
  const CarrierTrackingManualStatusResult({
    required this.items,
    required this.updated,
    required this.skipped,
  });

  factory CarrierTrackingManualStatusResult.fromJson(
    Map<String, dynamic> json,
  ) => _$CarrierTrackingManualStatusResultFromJson(json);

  final List<CarrierTrackingListItem> items;
  final int updated;
  final int skipped;

  Map<String, dynamic> toJson() =>
      _$CarrierTrackingManualStatusResultToJson(this);
}

/// Số đơn chậm theo hãng (khối `byCarrier`).
@JsonSerializable()
class SlowTrackingSummaryByCarrier {
  const SlowTrackingSummaryByCarrier({
    required this.adapterKey,
    required this.count,
  });

  factory SlowTrackingSummaryByCarrier.fromJson(Map<String, dynamic> json) =>
      _$SlowTrackingSummaryByCarrierFromJson(json);

  @JsonKey(unknownEnumValue: CarrierTrackingAdapter.unknown)
  final CarrierTrackingAdapter adapterKey;
  final int count;

  Map<String, dynamic> toJson() => _$SlowTrackingSummaryByCarrierToJson(this);
}

/// Cùng hình dạng với [SlowTrackingSummaryByCarrier].
typedef SlowArrivalSummaryByCarrier = SlowTrackingSummaryByCarrier;

/// Tóm tắt tracking CHẬM VẬN CHUYỂN của một xưởng: tạo label quá `thresholdDays` ngày mà chưa
/// in transit (gồm cả đơn chưa lấy được dữ liệu).
@JsonSerializable()
class SlowTrackingSummary {
  const SlowTrackingSummary({
    required this.thresholdDays,
    required this.total,
    required this.byCarrier,
    required this.notFetched,
    this.oldestDays,
  });

  factory SlowTrackingSummary.fromJson(Map<String, dynamic> json) =>
      _$SlowTrackingSummaryFromJson(json);

  final int thresholdDays;
  final int total;

  /// Luôn đủ HPW + KL (0 nếu không có).
  final List<SlowTrackingSummaryByCarrier> byCarrier;

  /// Số đơn chưa lấy được dữ liệu từ hãng — đã nằm trong [total].
  final int notFetched;

  /// Đơn chậm lâu nhất, số ngày (1 chữ số thập phân); null khi total = 0.
  final double? oldestDays;

  Map<String, dynamic> toJson() => _$SlowTrackingSummaryToJson(this);
}

/// Cùng kiểu với [SlowTrackingSummary].
typedef CarrierTrackingSlowSummary = SlowTrackingSummary;

/// Số đơn chưa tới nước đích theo nước (khối `byCountry`).
@JsonSerializable()
class SlowArrivalSummaryByCountry {
  const SlowArrivalSummaryByCountry({
    required this.country,
    required this.count,
  });

  factory SlowArrivalSummaryByCountry.fromJson(Map<String, dynamic> json) =>
      _$SlowArrivalSummaryByCountryFromJson(json);

  /// ISO-2; `'?'` nếu đơn không có nước.
  final String country;
  final int count;

  Map<String, dynamic> toJson() => _$SlowArrivalSummaryByCountryToJson(this);
}

/// Tóm tắt tracking CHƯA TỚI NƯỚC ĐÍCH của một xưởng (rời VN quá `thresholdDays` ngày, chưa
/// có mốc tới nước đích, chưa giao).
@JsonSerializable()
class SlowArrivalSummary {
  const SlowArrivalSummary({
    required this.thresholdDays,
    required this.total,
    required this.byCarrier,
    required this.byCountry,
    this.oldestDays,
    required this.unavailable,
  });

  factory SlowArrivalSummary.fromJson(Map<String, dynamic> json) =>
      _$SlowArrivalSummaryFromJson(json);

  final int thresholdDays;
  final int total;

  /// Luôn đủ HPW + KL (0 nếu không có).
  final List<SlowArrivalSummaryByCarrier> byCarrier;

  /// Theo nước đích, nhiều trước.
  final List<SlowArrivalSummaryByCountry> byCountry;

  /// Lâu nhất, số ngày kể từ rời VN (1 chữ số thập phân); null khi total = 0.
  final double? oldestDays;

  /// true = BE chưa có cột destination_arrived_at → total 0, không phải "không có đơn".
  final bool unavailable;

  Map<String, dynamic> toJson() => _$SlowArrivalSummaryToJson(this);
}

/// `data` của `GET /api/v1/shipping/tracking/slow-summary`: các field tracking chậm + khối
/// [slowArrival].
@JsonSerializable()
class CarrierTrackingSlowSummaryResponse extends SlowTrackingSummary {
  const CarrierTrackingSlowSummaryResponse({
    required super.thresholdDays,
    required super.total,
    required super.byCarrier,
    required super.notFetched,
    super.oldestDays,
    required this.slowArrival,
  });

  factory CarrierTrackingSlowSummaryResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$CarrierTrackingSlowSummaryResponseFromJson(json);

  final SlowArrivalSummary slowArrival;

  @override
  Map<String, dynamic> toJson() =>
      _$CarrierTrackingSlowSummaryResponseToJson(this);
}

/// Kết quả làm mới từng đơn.
@JsonSerializable()
class CarrierTrackingRefreshOutcome {
  const CarrierTrackingRefreshOutcome({
    required this.orderId,
    required this.ok,
    this.error,
  });

  factory CarrierTrackingRefreshOutcome.fromJson(Map<String, dynamic> json) =>
      _$CarrierTrackingRefreshOutcomeFromJson(json);

  final String orderId;
  final bool ok;
  final String? error;

  Map<String, dynamic> toJson() => _$CarrierTrackingRefreshOutcomeToJson(this);
}

/// Query của `GET /api/v1/shipping/tracking` (từ app/utils/carrierTracking.ts).
@JsonSerializable(createFactory: false)
class TrackingScreenQuery {
  const TrackingScreenQuery({
    required this.page,
    required this.pageSize,
    this.keyword,
    this.carrier,
    this.status,
    this.fromDate,
    this.toDate,
    this.deliveredFrom,
    this.deliveredTo,
    this.arrivedFrom,
    this.arrivedTo,
    this.sort,
    this.slow,
    this.slowArrival,
  });

  final int page;

  /// Tối đa 200, BE mặc định 50.
  final int pageSize;

  /// Tối đa 200 ký tự.
  final String? keyword;

  /// `HPW` | `KL`.
  final String? carrier;

  /// CSV các giá trị [CarrierTrackingFilterStatus] (VD `in_transit,delivered`).
  final String? status;

  /// Khoảng ngày tạo tracking, ISO, nửa khoảng `[from, to)`.
  final String? fromDate;
  final String? toDate;

  /// Khoảng ngày giao.
  final String? deliveredFrom;
  final String? deliveredTo;

  /// Khoảng ngày tới nước đích.
  final String? arrivedFrom;
  final String? arrivedTo;

  /// `<field>:<asc|desc>`, field thuộc `carrierTrackingSortFields`; BE mặc định
  /// `labelCreatedAt:desc`, null xếp cuối.
  final String? sort;

  /// Chỉ `true` mới lọc tracking chậm vận chuyển (tạo label quá N ngày mà chưa in transit).
  final bool? slow;

  /// Chỉ `true` mới lọc tracking đã rời VN quá N ngày mà chưa tới nước đích.
  final bool? slowArrival;

  Map<String, dynamic> toJson() => _$TrackingScreenQueryToJson(this);
}
