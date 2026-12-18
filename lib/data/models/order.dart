// Port từ shared/types/order.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';
import 'design.dart';
import 'technology.dart';
import 'workflow.dart';

part 'order.g.dart';

/// Tối đa 500 dòng mỗi đơn.
const int orderMaxItems = 500;

@JsonEnum(alwaysCreate: true)
enum OrderDifficultyLevel {
  normal,
  hard,
  @JsonValue('very_hard')
  veryHard,
  @JsonValue('__unknown__')
  unknown,
}

/// Nguồn của lượng đại lượng dẫn dắt: máy đọc từ file, hay người gõ tay.
@JsonEnum(alwaysCreate: true)
enum DriverQtySource {
  manual,
  parsed,
  @JsonValue('__unknown__')
  unknown,
}

/// Cột sắp xếp của danh sách đơn. `orderBy` nhận `field`, `field:asc` hoặc `field:desc`.
@JsonEnum(alwaysCreate: true)
enum OrderOrderBy { orderCode, status, sellingTotal, createdAt, updatedAt }

/// Loại đơn sinh từ đơn khác: gửi lại hàng đã giao (`resend`) hoặc tạo lại đơn (`recreate`).
@JsonEnum(alwaysCreate: true)
enum OrderReorderKind {
  resend,
  recreate,
  @JsonValue('__unknown__')
  unknown,
}

/// Lọc có / chưa có một thứ gắn với đơn (file Re-Design, nhãn vận chuyển, tracking).
@JsonEnum(alwaysCreate: true)
enum OrderPresenceFilter { has, none }

/// Lọc đơn chờ xuất phôi / chưa xuất phôi (`OrderFilter.warehouseExport`).
@JsonEnum(alwaysCreate: true)
enum OrderFilterWarehouseExport { waiting, none }

/// Cờ giữ dòng: `hold` Giữ lại · `pause` Tạm dừng.
@JsonEnum(alwaysCreate: true)
enum OrderItemHoldKind {
  hold,
  pause,
  @JsonValue('__unknown__')
  unknown,
}

/// Trạng thái một **vùng in trên một chiếc**, gộp từ ma trận bước × vị trí.
///
/// `done` nghĩa là vùng đó đã đi hết **mọi** bước, không phải vừa thêu xong.
@JsonEnum(alwaysCreate: true)
enum UnitPositionState {
  pending,
  running,
  done,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum OrderRedesignJobStatus {
  pending,
  processing,
  completed,
  failed,
  superseded,
  cancelled,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum OrderRedesignPublicationStatus {
  pending,
  published,
  blocked,
  superseded,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum OrderRedesignOrderResultStatus {
  accepted,
  partial,
  blocked,
  @JsonValue('__unknown__')
  unknown,
}

/// Lỗi sau giao do vận chuyển hay do sản xuất.
@JsonEnum(alwaysCreate: true)
enum AfterShipFault { shipping, production }

/// Vận đơn rút gọn kèm theo đơn — chỉ những gì cột Vận chuyển của danh sách đơn cần.
@JsonSerializable()
class OrderShipmentBrief {
  const OrderShipmentBrief({
    required this.id,
    this.carrierCode,
    this.carrierName,
    this.trackingNumber,
    this.labelUrl,
  });

  factory OrderShipmentBrief.fromJson(Map<String, dynamic> json) =>
      _$OrderShipmentBriefFromJson(json);

  final String id;
  final String? carrierCode;
  final String? carrierName;

  /// `null` = vận đơn đã tạo nhưng chưa có mã tra cứu.
  final String? trackingNumber;
  final String? labelUrl;

  Map<String, dynamic> toJson() => _$OrderShipmentBriefToJson(this);
}

/// Mã theo dõi / nhãn nhập tự do trên đơn (không cần vận đơn). `labelUrl` = file đã tải lên
/// hoặc link ngoài.
@JsonSerializable()
class OrderManualTracking {
  const OrderManualTracking({
    required this.id,
    this.carrierName,
    this.trackingNumber,
    this.labelKey,
    this.labelLink,
    this.labelUrl,
    required this.printable,
  });

  factory OrderManualTracking.fromJson(Map<String, dynamic> json) =>
      _$OrderManualTrackingFromJson(json);

  final String id;
  final String? carrierName;
  final String? trackingNumber;

  /// Key S3 khi nhãn là file tải lên (gửi lại nguyên khi sửa); null khi nhãn đến từ link
  /// hoặc chưa có.
  final String? labelKey;

  /// Link nhãn người dùng dán (nếu có).
  final String? labelLink;

  /// Link mở nhãn: file trên S3 nếu in được, không thì chính link dán.
  final String? labelUrl;

  /// Nhãn là file ảnh/PDF trên S3 — in được ở Trạm Xuất Nhanh; false = chỉ mở link xem.
  final bool printable;

  Map<String, dynamic> toJson() => _$OrderManualTrackingToJson(this);
}

@JsonSerializable()
class OrderSummary {
  const OrderSummary({
    required this.id,
    required this.sellerId,
    required this.orderCode,
    this.publicRef,
    this.orderNumber,
    this.source,
    required this.status,
    this.shipName,
    this.shipPhone,
    this.shipAddress1,
    this.shipAddress2,
    this.shipProvince,
    this.shipCity,
    this.shipCountryCode,
    this.shipPostalCode,
    this.shipEmail,
    required this.sellingTotal,
    required this.itemCount,
    required this.unitCount,
    required this.carrierNames,
    required this.trackingNumbers,
    required this.labelUrls,
    this.shipments,
    this.manualTrackings,
    this.createdByName,
    this.slaLevel,
    this.maxAgeHours,
    this.lateItemCount,
    this.reference,
    this.derivedOrders,
    required this.createdAt,
    this.updatedAt,
  });

  factory OrderSummary.fromJson(Map<String, dynamic> json) =>
      _$OrderSummaryFromJson(json);

  final String id;
  final String sellerId;

  /// Mã nội bộ, VD `HN-2608-00012`.
  final String orderCode;

  /// Mã tra cứu ngắn đưa cho khách, không đoán được từ mã đơn.
  final String? publicRef;
  final String? orderNumber;
  final String? source;
  final String status;
  final String? shipName;
  final String? shipPhone;
  final String? shipAddress1;
  final String? shipAddress2;
  final String? shipProvince;
  final String? shipCity;
  final String? shipCountryCode;
  final String? shipPostalCode;
  final String? shipEmail;
  final Money sellingTotal;
  final int itemCount;
  final int unitCount;

  /// Tên hãng vận chuyển của các vận đơn (không trùng). Rỗng là chưa có vận đơn.
  final List<String> carrierNames;

  /// Gom từ các vận đơn của đơn (mỗi kiện một vận đơn). Rỗng là chưa có tracking.
  final List<String> trackingNumbers;

  /// Link nhãn vận chuyển của các vận đơn đã có nhãn. Rỗng là chưa có nhãn.
  final List<String> labelUrls;

  /// Từng vận đơn của đơn (mỗi kiện một vận đơn).
  final List<OrderShipmentBrief>? shipments;

  /// Mã theo dõi / nhãn nhập tay trên đơn, cũ trước.
  final List<OrderManualTracking>? manualTrackings;

  /// Người tạo đơn, đọc từ nhật ký tạo đơn. null khi không tìm thấy nhật ký (đơn rất cũ).
  final String? createdByName;

  /// Mức cảnh báo SLA (0..4).
  final int? slaLevel;

  /// Số giờ chậm sản xuất của item lâu nhất.
  final num? maxAgeHours;

  /// Số item bị trễ trong đơn.
  final int? lateItemCount;

  /// Đơn này là bản gửi lại / tạo lại của đơn nào; `null` với đơn thường.
  final OrderReference? reference;

  /// Các đơn gửi lại / tạo lại sinh ra từ đơn này, cũ trước.
  final List<OrderReference>? derivedOrders;
  final String createdAt;
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$OrderSummaryToJson(this);
}

@JsonSerializable()
class OrderReference {
  const OrderReference({
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.kind,
  });

  factory OrderReference.fromJson(Map<String, dynamic> json) =>
      _$OrderReferenceFromJson(json);

  final String orderId;
  final String orderCode;

  /// Số đơn của khách (sàn / seller) — bỏ trống thì dùng mã đơn. Chỉ có ở `reference` (đơn gốc).
  final String? orderNumber;
  @JsonKey(unknownEnumValue: OrderReorderKind.unknown)
  final OrderReorderKind kind;

  Map<String, dynamic> toJson() => _$OrderReferenceToJson(this);
}

/// Một dòng trong [ReorderInput.items].
@JsonSerializable(createFactory: false)
class ReorderInputItem {
  const ReorderInputItem({required this.itemId, this.quantity});

  final String itemId;

  /// Bỏ trống = số lượng của dòng gốc.
  final int? quantity;

  Map<String, dynamic> toJson() => _$ReorderInputItemToJson(this);
}

/// Gửi lại hàng / tạo lại đơn từ một đơn có sẵn.
@JsonSerializable(createFactory: false)
class ReorderInput {
  const ReorderInput({
    required this.kind,
    this.items,
    this.reason,
    this.chargeSeller,
    this.targetWorkshopId,
    this.claim,
  });

  final OrderReorderKind kind;

  /// Bỏ trống với `recreate` = mọi dòng của đơn.
  final List<ReorderInputItem>? items;

  /// Bắt buộc với `resend` (VD "Kiện thất lạc", "Hàng hỏng khi giao").
  final String? reason;

  /// Chỉ `resend`: mặc định không tính tiền seller (lỗi giao hàng / sản xuất).
  final bool? chargeSeller;

  /// Tương thích payload cũ; chỉ chấp nhận ID xưởng của đơn gốc, khác xưởng bị từ chối.
  final String? targetWorkshopId;

  /// Bắt buộc khi gửi lại dòng ĐÃ GIAO: lý do (vận chuyển / sản xuất), ảnh, mô tả, chiếc lỗi.
  final AfterShipClaimPayload? claim;

  Map<String, dynamic> toJson() => _$ReorderInputToJson(this);
}

@JsonSerializable()
class ReorderResult {
  const ReorderResult({
    required this.orderId,
    required this.orderCode,
    required this.publicRef,
    required this.kind,
    required this.sourceOrderId,
    required this.workshopId,
    required this.warnings,
    this.reworkUnitCodes,
  });

  factory ReorderResult.fromJson(Map<String, dynamic> json) =>
      _$ReorderResultFromJson(json);

  final String orderId;
  final String orderCode;
  final String publicRef;
  @JsonKey(unknownEnumValue: OrderReorderKind.unknown)
  final OrderReorderKind kind;
  final String sourceOrderId;
  final String workshopId;

  /// Cùng xưởng: không loại bỏ dữ liệu dòng gốc do chuyển xưởng.
  final List<String> warnings;

  /// Lỗi do sản xuất: chiếc làm lại đã sinh sẵn ở trạng thái chờ phôi (rỗng nếu chưa tự duyệt được).
  final List<String>? reworkUnitCodes;

  Map<String, dynamic> toJson() => _$ReorderResultToJson(this);
}

/// Body gửi tới API lọc đơn (POST). Các danh sách là mảng, không phải chuỗi nối dấu phẩy.
@JsonSerializable(createFactory: false)
class OrderFilter extends PaginationParams {
  const OrderFilter({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.sellerId,
    this.status,
    this.keyword,
    this.warehouseExport,
    this.orderNumbers,
    this.orderRefs,
    this.itemRefs,
    this.trackingNumbers,
    this.sellerIds,
    this.itemStatuses,
    this.procedureStatuses,
    this.excludeStatuses,
    this.redesign,
    this.operatorPreview,
    this.shippingLabel,
    this.tracking,
    this.carrier,
    this.technologyId,
    this.technologyIds,
    this.lateProduction,
    this.slaLevel,
    this.orderBy,
  });

  final String? sellerId;
  final String? status;

  /// Mã đơn / mã tra cứu / số đơn seller.
  final String? keyword;
  final OrderFilterWarehouseExport? warehouseExport;

  /// Lọc mở rộng: tối đa 500 mã một lượt.
  final List<String>? orderNumbers;
  final List<String>? orderRefs;
  final List<String>? itemRefs;
  final List<String>? trackingNumbers;

  /// Nhiều khách gửi đơn (V1 billing_address_ids), không phải người tạo. Tối đa 200.
  final List<String>? sellerIds;

  /// `pending` · `picked` · `processing` · `waiting_for_ship` · `shipped` · `cancel`.
  final List<String>? itemStatuses;

  /// `pending` · `running` · `done`.
  final List<String>? procedureStatuses;

  /// Loại đơn có `orders.status` thuộc danh sách (VD `hold`, `cancel`, `cancelled`).
  /// Giá trị nhận: xem `orderStatusFilterValues` trong `schemas/order_schema.dart`.
  final List<String>? excludeStatuses;

  final OrderPresenceFilter? redesign;
  final OrderPresenceFilter? operatorPreview;
  final OrderPresenceFilter? shippingLabel;
  final OrderPresenceFilter? tracking;

  /// Đơn đã có / chưa có vận đơn với hãng nào.
  final OrderPresenceFilter? carrier;
  final String? technologyId;

  /// Đơn có ít nhất một dòng/vùng in thuộc một trong các công nghệ này. Tối đa 50.
  final List<String>? technologyIds;

  /// Lọc đơn chậm sản xuất theo SLA.
  final bool? lateProduction;

  /// Mức SLA cụ thể: `1`..`4` hoặc `ALL`.
  final String? slaLevel;

  /// Tên cột trong [OrderOrderBy], có thể kèm `:asc` / `:desc`.
  final String? orderBy;

  @override
  Map<String, dynamic> toJson() => _$OrderFilterToJson(this);
}

/// Một dòng của file xuất đơn hàng: **mỗi dòng là một item**, kèm đủ thông tin đơn chứa nó.
/// Tiền là chuỗi đơn vị nhỏ nhất.
@JsonSerializable()
class OrderExportRow {
  const OrderExportRow({
    required this.orderCode,
    this.orderNumber,
    this.publicRef,
    required this.orderStatus,
    this.sellerName,
    this.source,
    required this.orderCreatedAt,
    this.createdByName,
    this.orderNote,
    required this.orderTotal,
    required this.orderItemCount,
    this.shipName,
    this.shipPhone,
    this.shipEmail,
    this.shipAddress1,
    this.shipAddress2,
    this.shipCity,
    this.shipProvince,
    this.shipPostalCode,
    this.shipCountryCode,
    required this.carrierNames,
    required this.trackingNumbers,
    required this.itemCode,
    required this.itemId,
    this.externalItemId,
    required this.itemStatus,
    required this.productSku,
    required this.productName,
    required this.variantSku,
    this.variantName,
    required this.technologyCode,
    required this.printPositions,
    required this.quantity,
    required this.doneQty,
    this.difficultyLevel,
    this.driverQty,
    this.firstItemPrice,
    this.secondItemPrice,
    this.lineTotal,
    this.itemNote,
    this.designNote,
    this.holdKind,
    this.holdReason,
    this.refundAmount,
    this.refundReason,
    required this.mockupUrls,
    required this.productionFileUrls,
  });

  factory OrderExportRow.fromJson(Map<String, dynamic> json) =>
      _$OrderExportRowFromJson(json);

  final String orderCode;
  final String? orderNumber;
  final String? publicRef;
  final String orderStatus;
  final String? sellerName;
  final String? source;
  final String orderCreatedAt;
  final String? createdByName;
  final String? orderNote;
  final Money orderTotal;
  final int orderItemCount;
  final String? shipName;
  final String? shipPhone;
  final String? shipEmail;
  final String? shipAddress1;
  final String? shipAddress2;
  final String? shipCity;
  final String? shipProvince;
  final String? shipPostalCode;
  final String? shipCountryCode;
  final String carrierNames;
  final String trackingNumbers;

  /// Mã dòng hiển thị "MÃĐƠN.N".
  final String itemCode;

  /// Id nội bộ của dòng.
  final String itemId;

  /// itemID từ đối tác (nếu có).
  final String? externalItemId;
  final String itemStatus;
  final String productSku;
  final String productName;
  final String variantSku;
  final String? variantName;
  final String technologyCode;
  final String printPositions;
  final int quantity;
  final int doneQty;
  final String? difficultyLevel;
  final double? driverQty;
  final Money? firstItemPrice;
  final Money? secondItemPrice;
  final Money? lineTotal;
  final String? itemNote;
  final String? designNote;
  final String? holdKind;
  final String? holdReason;
  final Money? refundAmount;
  final String? refundReason;
  final String mockupUrls;
  final String productionFileUrls;

  Map<String, dynamic> toJson() => _$OrderExportRowToJson(this);
}

/// Một dòng NDJSON của luồng xuất đơn `POST /orders/export`.
sealed class OrderExportChunk {
  const OrderExportChunk();

  factory OrderExportChunk.fromJson(Map<String, dynamic> json) {
    switch (json['type']) {
      case 'meta':
        return OrderExportMetaChunk.fromJson(json);
      case 'rows':
        return OrderExportRowsChunk.fromJson(json);
      case 'error':
        return OrderExportErrorChunk.fromJson(json);
      case 'done':
        return const OrderExportDoneChunk();
      default:
        return UnknownOrderExportChunk(json);
    }
  }

  Map<String, dynamic> toJson();
}

@JsonSerializable()
class OrderExportMetaChunk extends OrderExportChunk {
  const OrderExportMetaChunk({required this.totalOrders});

  factory OrderExportMetaChunk.fromJson(Map<String, dynamic> json) =>
      _$OrderExportMetaChunkFromJson(json);

  final int totalOrders;

  @override
  Map<String, dynamic> toJson() => {
    'type': 'meta',
    ..._$OrderExportMetaChunkToJson(this),
  };
}

@JsonSerializable()
class OrderExportRowsChunk extends OrderExportChunk {
  const OrderExportRowsChunk({required this.rows});

  factory OrderExportRowsChunk.fromJson(Map<String, dynamic> json) =>
      _$OrderExportRowsChunkFromJson(json);

  final List<OrderExportRow> rows;

  @override
  Map<String, dynamic> toJson() => {
    'type': 'rows',
    ..._$OrderExportRowsChunkToJson(this),
  };
}

@JsonSerializable()
class OrderExportErrorChunk extends OrderExportChunk {
  const OrderExportErrorChunk({required this.message});

  factory OrderExportErrorChunk.fromJson(Map<String, dynamic> json) =>
      _$OrderExportErrorChunkFromJson(json);

  final String message;

  @override
  Map<String, dynamic> toJson() => {
    'type': 'error',
    ..._$OrderExportErrorChunkToJson(this),
  };
}

class OrderExportDoneChunk extends OrderExportChunk {
  const OrderExportDoneChunk();

  @override
  Map<String, dynamic> toJson() => {'type': 'done'};
}

/// Dòng có `type` lạ: giữ nguyên JSON gốc.
class UnknownOrderExportChunk extends OrderExportChunk {
  const UnknownOrderExportChunk(this.raw);

  final Map<String, dynamic> raw;

  @override
  Map<String, dynamic> toJson() => raw;
}

/// Số đơn theo trạng thái cho thanh lọc nhanh. Một đơn có thể nằm ở nhiều trạng thái (trạng
/// thái đơn và trạng thái từng dòng), nên tổng `byStatus` có thể lớn hơn `total`.
@JsonSerializable()
class OrderStatusCounts {
  const OrderStatusCounts({required this.total, required this.byStatus});

  factory OrderStatusCounts.fromJson(Map<String, dynamic> json) =>
      _$OrderStatusCountsFromJson(json);

  final int total;
  final Map<String, int> byStatus;

  Map<String, dynamic> toJson() => _$OrderStatusCountsToJson(this);
}

/// Một dòng đơn đã chốt giá. Mọi `snap*` là ảnh chụp giá sản phẩm lúc tạo đơn — đổi cấu hình
/// giá sau không hồi tố, báo cáo phải đọc các trường này.
///
/// `snapLineTotal = snapFirstItemPrice + (quantity − 1) × snapSecondItemPrice`: chiếc đầu
/// đắt hơn vì gánh chi phí căng khung, set máy, canh chỉ. Đơn tạo **trước** khi có hai bậc
/// giá thì `snapDriverTotal*` / `snap*ItemPrice` là `null` hoặc mang giá phẳng.
@JsonSerializable()
class OrderItem {
  const OrderItem({
    required this.id,
    this.externalItemId,
    required this.lineSequence,
    required this.productVariantId,
    required this.technologyId,
    this.workflowId,
    this.snapWorkflow,
    required this.technologyCode,
    required this.snapProductSku,
    required this.snapProductName,
    required this.snapVariantSku,
    required this.quantity,
    this.difficultyLevel,
    this.driverQty,
    this.driverQtySource,
    required this.status,
    this.snapBlankPrice,
    this.snapDriverUnit,
    this.snapDifficultyFee,
    this.snapOptionFee,
    this.snapDriverTotalFirst,
    this.snapDriverTotalSecond,
    this.snapFirstItemPrice,
    this.snapSecondItemPrice,
    this.snapLineTotal,
    this.holdKind,
    this.holdReason,
    this.heldAt,
    this.refundAmount,
    this.refundReason,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) =>
      _$OrderItemFromJson(json);

  final String id;

  /// Mã dòng hàng phía đối tác gửi sang (Partner Order API); null với nguồn khác.
  final String? externalItemId;

  /// Số dòng bền trong đơn — mã dòng `{orderCode}.{lineSequence}` khớp mã chiếc, tem và GangSheet.
  final int lineSequence;
  final String productVariantId;
  final String technologyId;
  final String? workflowId;
  final WorkflowSnapshot? snapWorkflow;
  final String technologyCode;
  final String snapProductSku;
  final String snapProductName;
  final String snapVariantSku;
  final int quantity;
  @JsonKey(unknownEnumValue: OrderDifficultyLevel.unknown)
  final OrderDifficultyLevel? difficultyLevel;
  final double? driverQty;
  @JsonKey(unknownEnumValue: DriverQtySource.unknown)
  final DriverQtySource? driverQtySource;
  final String status;
  final Money? snapBlankPrice;
  final String? snapDriverUnit;
  final Money? snapDifficultyFee;
  final Money? snapOptionFee;
  final Money? snapDriverTotalFirst;
  final Money? snapDriverTotalSecond;
  final Money? snapFirstItemPrice;
  final Money? snapSecondItemPrice;
  final Money? snapLineTotal;

  /// `hold` Giữ lại · `pause` Tạm dừng · `null` không giữ. Chặn duyệt, quét, QC, đóng gói.
  @JsonKey(unknownEnumValue: OrderItemHoldKind.unknown)
  final OrderItemHoldKind? holdKind;
  final String? holdReason;
  final String? heldAt;

  /// Tiền đã hoàn cho seller — chỉ có trên dòng đã huỷ bằng đường Hoàn tiền.
  final Money? refundAmount;
  final String? refundReason;

  Map<String, dynamic> toJson() => _$OrderItemToJson(this);
}

/// `unitCode` dạng `{mã đơn}.{số dòng}.{số chiếc}`, `qrPayload` dạng `U:{unitCode}`.
@JsonSerializable()
class OrderUnit {
  const OrderUnit({
    required this.id,
    required this.orderItemId,
    required this.unitCode,
    required this.unitIndex,
    required this.status,
    this.qrPayload,
  });

  factory OrderUnit.fromJson(Map<String, dynamic> json) =>
      _$OrderUnitFromJson(json);

  final String id;
  final String orderItemId;
  final String unitCode;
  final int unitIndex;
  final String status;

  /// `null` khi chiếc chưa sinh tem.
  final String? qrPayload;

  Map<String, dynamic> toJson() => _$OrderUnitToJson(this);
}

@JsonSerializable()
class UnitPosition {
  const UnitPosition({
    required this.productionUnitId,
    required this.seq,
    required this.printPosition,
    this.designId,
    required this.state,
  });

  factory UnitPosition.fromJson(Map<String, dynamic> json) =>
      _$UnitPositionFromJson(json);

  final String productionUnitId;

  /// Thứ tự chạy máy, đúng thứ tự người khai đơn xếp vùng in. Mảng đã sắp sẵn theo khoá này.
  final int seq;

  /// **PascalCase** (`Front`, `LeftChest`) — khác mọi enum khác của BE vốn đi snake_case.
  final String printPosition;

  /// Trỏ vào `designs` của **cùng dòng đơn**; url và số mũi tra sang mảng `designs`.
  final String? designId;
  @JsonKey(unknownEnumValue: UnitPositionState.unknown)
  final UnitPositionState state;

  Map<String, dynamic> toJson() => _$UnitPositionToJson(this);
}

/// Một chiếc trong chi tiết đơn. Mảng `units` đã sắp sẵn theo `unitCode`.
///
/// ⚠️ `positions` **rỗng không phải "đã xong"** mà là "dòng đơn chưa khai vùng in nào" — quét
/// chiếc đó vào máy sẽ bị chặn `no_positions_configured`.
@JsonSerializable()
class OrderDetailUnit extends OrderUnit {
  const OrderDetailUnit({
    required super.id,
    required super.orderItemId,
    required super.unitCode,
    required super.unitIndex,
    required super.status,
    super.qrPayload,
    required this.positions,
  });

  factory OrderDetailUnit.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailUnitFromJson(json);

  final List<UnitPosition> positions;

  @override
  Map<String, dynamic> toJson() => _$OrderDetailUnitToJson(this);
}

/// Công nghệ của một vùng in đã khai trong dòng đơn.
@JsonSerializable()
class OrderDetailItemPositionTechnology {
  const OrderDetailItemPositionTechnology({
    required this.printPosition,
    required this.technologyId,
    required this.technologyCode,
  });

  factory OrderDetailItemPositionTechnology.fromJson(
    Map<String, dynamic> json,
  ) => _$OrderDetailItemPositionTechnologyFromJson(json);

  final String printPosition;
  final String technologyId;
  final String technologyCode;

  Map<String, dynamic> toJson() =>
      _$OrderDetailItemPositionTechnologyToJson(this);
}

/// Một dòng đơn trong chi tiết đơn, mang thẳng chiếc và ảnh của **chính nó**.
///
/// ⚠️ **`units.length` có thể lớn hơn `quantity`**: chiếc `scrapped` đã có bản làm lại vẫn
/// nằm trong mảng. Đếm hàng tốt thì lọc theo `status`.
@JsonSerializable()
class OrderDetailItem extends OrderItem {
  const OrderDetailItem({
    required super.id,
    super.externalItemId,
    required super.lineSequence,
    required super.productVariantId,
    required super.technologyId,
    super.workflowId,
    super.snapWorkflow,
    required super.technologyCode,
    required super.snapProductSku,
    required super.snapProductName,
    required super.snapVariantSku,
    required super.quantity,
    super.difficultyLevel,
    super.driverQty,
    super.driverQtySource,
    required super.status,
    super.snapBlankPrice,
    super.snapDriverUnit,
    super.snapDifficultyFee,
    super.snapOptionFee,
    super.snapDriverTotalFirst,
    super.snapDriverTotalSecond,
    super.snapFirstItemPrice,
    super.snapSecondItemPrice,
    super.snapLineTotal,
    super.holdKind,
    super.holdReason,
    super.heldAt,
    super.refundAmount,
    super.refundReason,
    required this.orderId,
    required this.stockQty,
    required this.doneQty,
    required this.productionStarted,
    this.unitStage,
    required this.reworkOpenQty,
    this.variantName,
    this.productImageUrl,
    required this.printPositions,
    this.positionTechnologies,
    this.optionValues,
    this.itemNote,
    this.designNote,
    this.adminNote,
    required this.units,
    required this.designs,
  });

  factory OrderDetailItem.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailItemFromJson(json);

  final String orderId;

  /// Tồn phôi hiện tại của biến thể tại xưởng của đơn (không trừ phần đã giữ cho đơn khác).
  final int stockQty;

  /// Số chiếc đã xong sản xuất (kể cả đã qua QC/đóng gói), so với `quantity`.
  final int doneQty;

  /// Đã có chiếc được quét bước: đang sản xuất thật, không huỷ được nữa.
  final bool productionStarted;

  /// Trạng thái chiếc chậm nhất của dòng; `null` khi dòng chưa sinh chiếc.
  final String? unitStage;

  /// Số chiếc làm lại (QC trượt sinh ra) chưa làm xong.
  final int reworkOpenQty;

  /// Tên tổ hợp option, VD `Black/M` — đọc từ **danh mục hiện tại**, biến thể đã xoá trả
  /// `null`. Thứ bất biến để in chứng từ là `snapVariantSku` và `snapProductName`.
  final String? variantName;

  /// Ảnh đầu tiên của sản phẩm; `null` khi sản phẩm chưa có ảnh.
  final String? productImageUrl;

  /// Vùng in đã khai cho dòng; cửa duyệt đòi đủ mockup + tệp máy cho từng vùng.
  final List<String> printPositions;

  /// Công nghệ từng vùng đã khai. Dòng trộn công nghệ có nhiều mã khác nhau ở đây;
  /// `technologyCode` là công nghệ CHÍNH (vùng đầu tiên lúc lên đơn).
  final List<OrderDetailItemPositionTechnology>? positionTechnologies;

  /// VD `{ size: 'M', color: 'Black' }`; `{}` khi mặt hàng không có option nào.
  final Map<String, String>? optionValues;

  /// Dặn thợ chạy chuyền.
  final String? itemNote;

  /// Dặn người dựng file, cho cả dòng.
  final String? designNote;

  /// **Chỉ nội bộ xưởng** — tuyệt đối không render ở màn chuyền hay trạm máy. Vắng mặt khi
  /// người xem là seller.
  final String? adminNote;
  final List<OrderDetailUnit> units;
  final List<DesignFile> designs;

  @override
  Map<String, dynamic> toJson() => _$OrderDetailItemToJson(this);
}

/// Chi tiết đơn, **phẳng**: mọi trường đầu đơn nằm ở gốc, `units`/`designs` nằm trong từng dòng.
@JsonSerializable()
class OrderDetail extends OrderSummary {
  const OrderDetail({
    required super.id,
    required super.sellerId,
    required super.orderCode,
    super.publicRef,
    super.orderNumber,
    super.source,
    required super.status,
    super.shipName,
    super.shipPhone,
    super.shipAddress1,
    super.shipAddress2,
    super.shipProvince,
    super.shipCity,
    super.shipCountryCode,
    super.shipPostalCode,
    super.shipEmail,
    required super.sellingTotal,
    required super.itemCount,
    required super.unitCount,
    required super.carrierNames,
    required super.trackingNumbers,
    required super.labelUrls,
    super.shipments,
    super.manualTrackings,
    super.createdByName,
    super.slaLevel,
    super.maxAgeHours,
    super.lateItemCount,
    super.reference,
    super.derivedOrders,
    required super.createdAt,
    super.updatedAt,
    this.note,
    required this.items,
  });

  factory OrderDetail.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailFromJson(json);

  /// Ghi chú đầu đơn — người nhận đơn và người đóng gói đọc.
  final String? note;
  final List<OrderDetailItem> items;

  @override
  Map<String, dynamic> toJson() => _$OrderDetailToJson(this);
}

/// Một đơn trong **danh sách**: cùng hình dạng với chi tiết đơn, kèm `items[]` và `designs[]`.
///
/// ⚠️ **`units` luôn rỗng ở đây, và đó là cố ý**. Cần con số tổng thì đọc `unitCount`; cần
/// tiến độ thì mở chi tiết. Payload nặng — đừng để `pageSize` chạm trần 200.
typedef OrderListRow = OrderDetail;

@JsonSerializable()
class OrderRedesignCapability {
  const OrderRedesignCapability({required this.enabled, this.reasonCode});

  factory OrderRedesignCapability.fromJson(Map<String, dynamic> json) =>
      _$OrderRedesignCapabilityFromJson(json);

  final bool enabled;
  final String? reasonCode;

  Map<String, dynamic> toJson() => _$OrderRedesignCapabilityToJson(this);
}

@JsonSerializable()
class OrderRedesignJob {
  const OrderRedesignJob({
    required this.jobId,
    required this.orderId,
    required this.orderItemId,
    required this.designId,
    required this.status,
    required this.renderFingerprint,
    this.progressStage,
    this.progressCompleted,
    this.progressTotal,
    required this.attemptCount,
    this.lastError,
    required this.publicationStatus,
    this.reasonCode,
    this.requestedByName,
    required this.requestReason,
    this.artifactUrl,
    this.currentArtifactUrl,
    required this.requestedAt,
    this.completedAt,
  });

  factory OrderRedesignJob.fromJson(Map<String, dynamic> json) =>
      _$OrderRedesignJobFromJson(json);

  final String jobId;
  final String orderId;
  final String orderItemId;
  final String designId;
  @JsonKey(unknownEnumValue: OrderRedesignJobStatus.unknown)
  final OrderRedesignJobStatus status;
  final String renderFingerprint;
  final String? progressStage;
  final int? progressCompleted;
  final int? progressTotal;
  final int attemptCount;
  final String? lastError;
  @JsonKey(unknownEnumValue: OrderRedesignPublicationStatus.unknown)
  final OrderRedesignPublicationStatus publicationStatus;
  final String? reasonCode;
  final String? requestedByName;
  final String requestReason;
  final String? artifactUrl;
  final String? currentArtifactUrl;
  final String requestedAt;
  final String? completedAt;

  Map<String, dynamic> toJson() => _$OrderRedesignJobToJson(this);
}

@JsonSerializable()
class OrderRedesignDesignIssue {
  const OrderRedesignDesignIssue({
    this.designId,
    this.orderItemId,
    this.technologyCode,
    required this.reasonCode,
  });

  factory OrderRedesignDesignIssue.fromJson(Map<String, dynamic> json) =>
      _$OrderRedesignDesignIssueFromJson(json);

  final String? designId;
  final String? orderItemId;
  final String? technologyCode;
  final String reasonCode;

  Map<String, dynamic> toJson() => _$OrderRedesignDesignIssueToJson(this);
}

@JsonSerializable()
class OrderRedesignOrderResult {
  const OrderRedesignOrderResult({
    required this.orderId,
    required this.orderCode,
    required this.status,
    this.reasonCode,
    required this.jobs,
    required this.issues,
  });

  factory OrderRedesignOrderResult.fromJson(Map<String, dynamic> json) =>
      _$OrderRedesignOrderResultFromJson(json);

  final String orderId;
  final String orderCode;
  @JsonKey(unknownEnumValue: OrderRedesignOrderResultStatus.unknown)
  final OrderRedesignOrderResultStatus status;
  final String? reasonCode;
  final List<OrderRedesignJob> jobs;
  final List<OrderRedesignDesignIssue> issues;

  Map<String, dynamic> toJson() => _$OrderRedesignOrderResultToJson(this);
}

@JsonSerializable()
class OrderRedesignBatchResult {
  const OrderRedesignBatchResult({
    required this.acceptedJobCount,
    required this.orders,
  });

  factory OrderRedesignBatchResult.fromJson(Map<String, dynamic> json) =>
      _$OrderRedesignBatchResultFromJson(json);

  final int acceptedJobCount;
  final List<OrderRedesignOrderResult> orders;

  Map<String, dynamic> toJson() => _$OrderRedesignBatchResultToJson(this);
}

@JsonSerializable(createFactory: false)
class CreateOrderRedesignInput {
  const CreateOrderRedesignInput({
    required this.orderIds,
    required this.requestKey,
  });

  final List<String> orderIds;
  final String requestKey;

  Map<String, dynamic> toJson() => _$CreateOrderRedesignInputToJson(this);
}

/// Một dòng trong hàng đợi việc: đơn `PENDING` còn thiếu dữ liệu nên chưa vào sản xuất được.
/// Đây là **bộ lọc**, không phải trạng thái đơn mới — sửa xong dòng tự rời hàng đợi.
///
/// `missing`/`missingText` dùng đúng bộ mã của lỗi `production_gate_unmet`.
@JsonSerializable()
class OrderWorkQueueRow {
  const OrderWorkQueueRow({
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.sellerId,
    this.sellerName,
    required this.orderItemId,
    required this.productSku,
    required this.productName,
    required this.variantSku,
    this.variantName,
    this.optionValues,
    required this.quantity,
    required this.missing,
    required this.missingText,
    required this.orderCreatedAt,
  });

  factory OrderWorkQueueRow.fromJson(Map<String, dynamic> json) =>
      _$OrderWorkQueueRowFromJson(json);

  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final String sellerId;
  final String? sellerName;
  final String orderItemId;
  final String productSku;
  final String productName;
  final String variantSku;

  /// Tên tổ hợp option cho người đọc (`Black/M`).
  final String? variantName;
  final Map<String, String>? optionValues;
  final int quantity;
  final List<String> missing;
  final List<String> missingText;
  final String orderCreatedAt;

  Map<String, dynamic> toJson() => _$OrderWorkQueueRowToJson(this);
}

@JsonSerializable(createFactory: false)
class OrderWorkQueueParams extends PaginationParams {
  const OrderWorkQueueParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.sellerId,
  });

  final String? sellerId;

  @override
  Map<String, dynamic> toJson() => _$OrderWorkQueueParamsToJson(this);
}

/// **Một phần tử = một vùng in**, không phải một tệp: mỗi vùng mang mockup cộng đúng một tệp
/// nạp máy. Danh sách vị trí in để tính giá suy ra từ chính mảng này.
@JsonSerializable(createFactory: false)
class CreateOrderDesignInput {
  const CreateOrderDesignInput({
    required this.printPosition,
    this.driverQty,
    required this.mockupImage,
    this.embroideryImage,
    this.designImage,
    this.stitchCount,
    this.colorCount,
    this.note,
    this.isPrintOversize,
  });

  final String printPosition;

  /// Lượng đại lượng dẫn dắt đo tại vùng đó: số mũi với thêu, diện tích với in.
  ///
  /// **Bỏ trống = để hệ thống tự đọc số mũi từ tệp thêu** (nguồn `parsed`) — đơn lúc đó
  /// **chưa tính đủ giá**. Có gõ tay thì nguồn là `manual`.
  final double? driverQty;

  /// Bắt buộc ở **mọi** vùng — thiếu là 400 kèm path `items[0].designs[1].mockupImage`.
  final String mockupImage;

  /// Bắt buộc khi công nghệ là thêu.
  final String? embroideryImage;

  /// Bắt buộc khi công nghệ **không** phải thêu.
  final String? designImage;

  /// Kế thừa từ cấu hình mặt hàng; chỉ có nghĩa với dòng thêu.
  final int? stitchCount;
  final int? colorCount;

  /// Ghi chú cho riêng vùng in này — người đứng máy đọc.
  final String? note;

  /// Oversize cho design sản xuất của vùng này. Bỏ trống = kế thừa cấu hình
  /// product-position-technology. Mockup luôn không Oversize.
  final bool? isPrintOversize;

  Map<String, dynamic> toJson() => _$CreateOrderDesignInputToJson(this);
}

@JsonSerializable(createFactory: false)
class CreateOrderItemInput {
  const CreateOrderItemInput({
    required this.productVariantId,
    required this.technologyId,
    this.workflowId,
    required this.technology,
    required this.quantity,
    this.difficultyLevel,
    this.optionMaterialIds,
    this.driverQtySource,
    this.itemNote,
    this.designNote,
    this.adminNote,
    required this.designs,
  });

  final String productVariantId;
  final String technologyId;

  /// Quy trình đang bật cho xưởng; backend chụp lại toàn bộ bước khi tạo đơn.
  final String? workflowId;

  /// **Mã** công nghệ (`EMB`…), bắt buộc — quyết định BE đòi `embroideryImage` hay `designImage`.
  /// Lấy cùng [technologyId] từ **cùng một** lựa chọn.
  final String technology;
  final int quantity;
  final OrderDifficultyLevel? difficultyLevel;
  final List<String>? optionMaterialIds;
  final DriverQtySource? driverQtySource;
  final String? itemNote;
  final String? designNote;

  /// Chỉ nội bộ xưởng — không bao giờ hiện ở màn chuyền hay trạm máy.
  final String? adminNote;

  /// **Thứ tự khai là thứ tự chạy máy** — đừng sort lại trước khi gửi.
  final List<CreateOrderDesignInput> designs;

  Map<String, dynamic> toJson() => _$CreateOrderItemInputToJson(this);
}

/// Tối đa 500 dòng mỗi đơn. Giá chốt một lần ngay lúc tạo, không hồi tố.
@JsonSerializable(createFactory: false)
class CreateOrderInput {
  const CreateOrderInput({
    required this.sellerId,
    this.orderNumber,
    this.orderNote,
    this.shipName,
    this.shipPhone,
    this.shipAddress1,
    this.shipAddress2,
    this.shipProvince,
    this.shipCity,
    this.shipCountryCode,
    this.shipPostalCode,
    this.shipEmail,
    required this.items,
  });

  final String sellerId;

  /// ≤128 ký tự, phải chưa dùng cho seller đó.
  final String? orderNumber;

  /// Ghi chú đầu đơn — người nhận đơn và người đóng gói đọc.
  final String? orderNote;
  final String? shipName;
  final String? shipPhone;
  final String? shipAddress1;
  final String? shipAddress2;
  final String? shipProvince;
  final String? shipCity;
  final String? shipCountryCode;
  final String? shipPostalCode;
  final String? shipEmail;
  final List<CreateOrderItemInput> items;

  Map<String, dynamic> toJson() => _$CreateOrderInputToJson(this);
}

@JsonSerializable()
class CreateOrderResult {
  const CreateOrderResult({
    required this.orderId,
    required this.orderCode,
    required this.publicRef,
  });

  factory CreateOrderResult.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderResultFromJson(json);

  final String orderId;
  final String orderCode;
  final String publicRef;

  Map<String, dynamic> toJson() => _$CreateOrderResultToJson(this);
}

/// Sửa **chỉ** khối giao hàng của đầu đơn sau khi tạo (`PATCH /orders/{id}`, quyền `Order.Edit`).
///
/// Các trường giao hàng gửi `null` khi để trống (giống web gửi nguyên form), nên truyền đủ
/// giá trị hiện tại cho các ô không sửa. `note` bỏ trống thì BE giữ nguyên ghi chú cũ.
@JsonSerializable(createFactory: false)
class UpdateOrderShippingInput {
  const UpdateOrderShippingInput({
    this.shipName,
    this.shipPhone,
    this.shipAddress1,
    this.shipAddress2,
    this.shipProvince,
    this.shipCity,
    this.shipCountryCode,
    this.shipEmail,
    this.note,
  });

  @JsonKey(includeIfNull: true)
  final String? shipName;
  @JsonKey(includeIfNull: true)
  final String? shipPhone;
  @JsonKey(includeIfNull: true)
  final String? shipAddress1;
  @JsonKey(includeIfNull: true)
  final String? shipAddress2;
  @JsonKey(includeIfNull: true)
  final String? shipProvince;
  @JsonKey(includeIfNull: true)
  final String? shipCity;
  @JsonKey(includeIfNull: true)
  final String? shipCountryCode;
  @JsonKey(includeIfNull: true)
  final String? shipEmail;
  final String? note;

  Map<String, dynamic> toJson() => _$UpdateOrderShippingInputToJson(this);
}

/// Một công nghệ dòng đơn có thể đổi sang.
@JsonSerializable()
class OrderItemTechnologyOption {
  const OrderItemTechnologyOption({
    required this.technologyId,
    required this.technologyCode,
    required this.technologyName,
    this.driverKind,
    required this.available,
    this.reasonCode,
    this.message,
  });

  factory OrderItemTechnologyOption.fromJson(Map<String, dynamic> json) =>
      _$OrderItemTechnologyOptionFromJson(json);

  final String technologyId;
  final String technologyCode;
  final String technologyName;
  @JsonKey(unknownEnumValue: TechnologyDriverKind.unknown)
  final TechnologyDriverKind? driverKind;

  /// Đổi sang được không — server chạy thử ĐÚNG các bước của sửa dòng.
  final bool available;
  final String? reasonCode;

  /// Câu giải thích khi không đổi được (đã là tiếng Việt cho người dùng).
  final String? message;

  Map<String, dynamic> toJson() => _$OrderItemTechnologyOptionToJson(this);
}

@JsonSerializable()
class OrderItemTechnologyOptions {
  const OrderItemTechnologyOptions({
    required this.currentTechnologyId,
    required this.editable,
    this.reasonCode,
    required this.options,
  });

  factory OrderItemTechnologyOptions.fromJson(Map<String, dynamic> json) =>
      _$OrderItemTechnologyOptionsFromJson(json);

  final String currentTechnologyId;

  /// Dòng còn đổi công nghệ được (PENDING, chưa Pick, chưa sinh chiếc); false → `reasonCode`.
  final bool editable;
  final String? reasonCode;
  final List<OrderItemTechnologyOption> options;

  Map<String, dynamic> toJson() => _$OrderItemTechnologyOptionsToJson(this);
}

/// Một vùng in trong [UpdateOrderItemInput.positions].
@JsonSerializable(createFactory: false)
class UpdateOrderItemInputPosition {
  const UpdateOrderItemInputPosition({
    required this.printPosition,
    this.driverQty,
  });

  final String printPosition;
  final double? driverQty;

  Map<String, dynamic> toJson() => _$UpdateOrderItemInputPositionToJson(this);
}

/// Sửa một dòng đơn. Chỉ gửi trường mình sửa — trường bỏ trống được GIỮ NGUYÊN.
///
/// Muốn **xoá** ghi chú (gửi `null` thật) thì đưa tên trường vào [clearFields], VD
/// `{'itemNote'}`. `positions`/`optionMaterialIds` bỏ trống = giữ nguyên; gửi mảng (kể cả
/// rỗng) = thay cả bộ. Đổi công nghệ phải kèm `expectedTechnologyId` (công nghệ đang thấy);
/// dòng đã bị đổi ở nơi khác → 409 `item_changed_concurrently`.
@JsonSerializable(createFactory: false)
class UpdateOrderItemInput {
  const UpdateOrderItemInput({
    this.quantity,
    this.technologyId,
    this.expectedTechnologyId,
    this.difficultyLevel,
    this.itemNote,
    this.adminNote,
    this.designNote,
    this.positions,
    this.optionMaterialIds,
    this.clearFields = const {},
  });

  final int? quantity;
  final String? technologyId;
  final String? expectedTechnologyId;
  final OrderDifficultyLevel? difficultyLevel;
  final String? itemNote;
  final String? adminNote;
  final String? designNote;
  final List<UpdateOrderItemInputPosition>? positions;
  final List<String>? optionMaterialIds;

  /// Tên các trường gửi `null` thật (xoá giá trị): `difficultyLevel`, `itemNote`,
  /// `adminNote`, `designNote`. Không đi vào JSON.
  @JsonKey(includeToJson: false)
  final Set<String> clearFields;

  Map<String, dynamic> toJson() => {
    for (final field in clearFields) field: null,
    ..._$UpdateOrderItemInputToJson(this),
  };
}

/// Kết quả huỷ một dòng đơn. `returnDocCode = null` nghĩa là huỷ lúc chưa xuất phôi nên không
/// động vào tồn; khác null là mã phiếu hoàn kho vừa sinh. Mọi dòng đều huỷ thì đơn tự chuyển
/// sang huỷ — đọc `orderStatus`.
@JsonSerializable()
class CancelOrderItemResult {
  const CancelOrderItemResult({this.returnDocCode, required this.orderStatus});

  factory CancelOrderItemResult.fromJson(Map<String, dynamic> json) =>
      _$CancelOrderItemResultFromJson(json);

  final String? returnDocCode;
  final String orderStatus;

  Map<String, dynamic> toJson() => _$CancelOrderItemResultToJson(this);
}

@JsonSerializable()
class RefundOrderItemResult extends CancelOrderItemResult {
  const RefundOrderItemResult({
    super.returnDocCode,
    required super.orderStatus,
    required this.refundAmount,
  });

  factory RefundOrderItemResult.fromJson(Map<String, dynamic> json) =>
      _$RefundOrderItemResultFromJson(json);

  final Money refundAmount;

  @override
  Map<String, dynamic> toJson() => _$RefundOrderItemResultToJson(this);
}

/// Một việc trong nhật ký đơn. `summary` BE viết sẵn cho người đọc.
@JsonSerializable()
class OrderLogEntry {
  const OrderLogEntry({
    required this.at,
    required this.action,
    required this.entityType,
    required this.summary,
    this.actorName,
  });

  factory OrderLogEntry.fromJson(Map<String, dynamic> json) =>
      _$OrderLogEntryFromJson(json);

  final String at;
  final String action;
  final String entityType;
  final String summary;
  final String? actorName;

  Map<String, dynamic> toJson() => _$OrderLogEntryToJson(this);
}

/// Ảnh chứng minh của khiếu nại, đã tải lên S3.
@JsonSerializable(createFactory: false)
class AfterShipClaimPayloadPhoto {
  const AfterShipClaimPayloadPhoto({required this.s3Key});

  final String s3Key;

  Map<String, dynamic> toJson() => _$AfterShipClaimPayloadPhotoToJson(this);
}

/// Phần khiếu nại gửi kèm hoàn tiền / gửi lại dòng đã giao — khớp `AfterShipClaimSchema`.
@JsonSerializable(createFactory: false)
class AfterShipClaimPayload {
  const AfterShipClaimPayload({
    required this.fault,
    required this.description,
    required this.photos,
    required this.unitIds,
  });

  final AfterShipFault fault;
  final String description;
  final List<AfterShipClaimPayloadPhoto> photos;
  final List<String> unitIds;

  Map<String, dynamic> toJson() => _$AfterShipClaimPayloadToJson(this);
}

/// Một chiếc đã giao của đơn, kèm QC đã kiểm đạt — người chịu mặc định khi lỗi do sản xuất.
@JsonSerializable()
class AfterShipUnit {
  const AfterShipUnit({
    required this.unitId,
    required this.unitCode,
    required this.orderItemId,
    required this.status,
    this.qcUserId,
    this.qcName,
  });

  factory AfterShipUnit.fromJson(Map<String, dynamic> json) =>
      _$AfterShipUnitFromJson(json);

  final String unitId;
  final String unitCode;
  final String orderItemId;
  final String status;
  final String? qcUserId;
  final String? qcName;

  Map<String, dynamic> toJson() => _$AfterShipUnitToJson(this);
}
