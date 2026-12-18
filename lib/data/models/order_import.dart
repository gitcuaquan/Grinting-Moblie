// Port từ shared/types/order-import.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'order_import.g.dart';

@JsonEnum(alwaysCreate: true)
enum OrderImportOrderStatus {
  ok,
  error,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum OrderImportBatchStatus {
  queued,
  validating,
  ready,
  processing,
  completed,
  failed,
  cancelled,
  @JsonValue('__unknown__')
  unknown,
}

/// Một thông báo của lô nhập, gắn đúng dòng file (đếm như Excel, dòng tiêu đề là 1) và cột khi
/// xác định được. `rowNumber = null` là thông báo của cả đơn.
@JsonSerializable()
class OrderImportMessage {
  const OrderImportMessage({
    this.rowNumber,
    this.field,
    required this.message,
    this.code,
  });

  factory OrderImportMessage.fromJson(Map<String, dynamic> json) =>
      _$OrderImportMessageFromJson(json);

  final int? rowNumber;
  final String? field;
  final String message;
  final String? code;

  Map<String, dynamic> toJson() => _$OrderImportMessageToJson(this);
}

/// Một vùng in của dòng đơn sẽ tạo, kèm công nghệ của vùng (một dòng trộn được công nghệ).
@JsonSerializable()
class OrderImportPosition {
  const OrderImportPosition({
    required this.printPosition,
    required this.technologyCode,
  });

  factory OrderImportPosition.fromJson(Map<String, dynamic> json) =>
      _$OrderImportPositionFromJson(json);

  final String printPosition;
  final String technologyCode;

  Map<String, dynamic> toJson() => _$OrderImportPositionToJson(this);
}

/// Một dòng file = một dòng đơn.
@JsonSerializable()
class OrderImportItem {
  const OrderImportItem({
    required this.rowNumber,
    required this.variantSku,
    this.productName,
    this.quantity,
    required this.positions,
    this.lineTotal,
  });

  factory OrderImportItem.fromJson(Map<String, dynamic> json) =>
      _$OrderImportItemFromJson(json);

  final int rowNumber;
  final String variantSku;
  final String? productName;
  final int? quantity;
  final List<OrderImportPosition> positions;

  /// Chỉ có khi đơn qua được toàn bộ luật tạo đơn (giá chốt theo bảng giá vị trí đang hiệu lực).
  final Money? lineTotal;

  Map<String, dynamic> toJson() => _$OrderImportItemToJson(this);
}

@JsonSerializable()
class OrderImportBatchResponse {
  const OrderImportBatchResponse({
    required this.id,
    required this.status,
    required this.fileName,
    this.totalRows,
  });

  factory OrderImportBatchResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderImportBatchResponseFromJson(json);

  final String id;
  @JsonKey(unknownEnumValue: OrderImportBatchStatus.unknown)
  final OrderImportBatchStatus status;
  final String fileName;
  final int? totalRows;

  Map<String, dynamic> toJson() => _$OrderImportBatchResponseToJson(this);
}

@JsonSerializable()
class OrderImportBatchProgress extends OrderImportBatchResponse {
  const OrderImportBatchProgress({
    required super.id,
    required super.status,
    required super.fileName,
    super.totalRows,
    required this.sellerId,
    required this.totalOrders,
    required this.processedOrders,
    required this.successOrders,
    required this.failedOrders,
    required this.remainingOrders,
    required this.errorCount,
    required this.warningCount,
    this.startedAt,
    this.completedAt,
    this.lastError,
    this.result,
  });

  factory OrderImportBatchProgress.fromJson(Map<String, dynamic> json) =>
      _$OrderImportBatchProgressFromJson(json);

  final String sellerId;
  final int totalOrders;
  final int processedOrders;
  final int successOrders;
  final int failedOrders;

  /// Đơn chưa xử lý khi lô dừng = total − success − failed. Phân biệt "hoàn tất một phần"
  /// (`status = failed` nhưng `successOrders > 0`) với "thất bại hoàn toàn".
  final int remainingOrders;
  final int errorCount;
  final int warningCount;
  final String? startedAt;
  final String? completedAt;
  final String? lastError;
  final OrderImportResult? result;

  @override
  Map<String, dynamic> toJson() => _$OrderImportBatchProgressToJson(this);
}

/// Một dòng trong lịch sử lô nhập (không kèm `result` lớn).
@JsonSerializable()
class OrderImportBatchSummary {
  const OrderImportBatchSummary({
    required this.id,
    required this.status,
    required this.fileName,
    required this.sellerId,
    required this.createdBy,
    required this.totalRows,
    required this.totalOrders,
    required this.processedOrders,
    required this.successOrders,
    required this.failedOrders,
    required this.remainingOrders,
    required this.errorCount,
    required this.warningCount,
    required this.createdAt,
    this.startedAt,
    this.completedAt,
    this.lastError,
  });

  factory OrderImportBatchSummary.fromJson(Map<String, dynamic> json) =>
      _$OrderImportBatchSummaryFromJson(json);

  final String id;
  @JsonKey(unknownEnumValue: OrderImportBatchStatus.unknown)
  final OrderImportBatchStatus status;
  final String fileName;
  final String sellerId;
  final String createdBy;
  final int totalRows;
  final int totalOrders;
  final int processedOrders;
  final int successOrders;
  final int failedOrders;
  final int remainingOrders;
  final int errorCount;
  final int warningCount;
  final String createdAt;
  final String? startedAt;
  final String? completedAt;
  final String? lastError;

  Map<String, dynamic> toJson() => _$OrderImportBatchSummaryToJson(this);
}

/// Một order đã tạo của lô (truy vết batch → order).
@JsonSerializable()
class OrderImportCreatedOrder {
  const OrderImportCreatedOrder({
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.orderIndex,
  });

  factory OrderImportCreatedOrder.fromJson(Map<String, dynamic> json) =>
      _$OrderImportCreatedOrderFromJson(json);

  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final int orderIndex;

  Map<String, dynamic> toJson() => _$OrderImportCreatedOrderToJson(this);
}

@JsonSerializable()
class OrderImportOrder {
  const OrderImportOrder({
    required this.orderNumber,
    required this.rowNumbers,
    required this.status,
    this.shipName,
    this.shipCountryCode,
    required this.items,
    this.sellingTotal,
    this.orderCode,
    this.orderId,
    required this.errors,
    required this.warnings,
  });

  factory OrderImportOrder.fromJson(Map<String, dynamic> json) =>
      _$OrderImportOrderFromJson(json);

  final String orderNumber;
  final List<int> rowNumbers;
  @JsonKey(unknownEnumValue: OrderImportOrderStatus.unknown)
  final OrderImportOrderStatus status;
  final String? shipName;
  final String? shipCountryCode;
  final List<OrderImportItem> items;
  final Money? sellingTotal;

  /// Mã GRT — chỉ có sau khi tạo thật.
  final String? orderCode;
  final String? orderId;
  final List<OrderImportMessage> errors;
  final List<OrderImportMessage> warnings;

  Map<String, dynamic> toJson() => _$OrderImportOrderToJson(this);
}

/// Kết quả xem trước / tạo đơn. Xem trước chạy đủ luật tạo đơn rồi huỷ, không ghi gì.
///
/// **Bước kiểm là tất cả-hoặc-không**: còn một lỗi thì KHÔNG đơn nào được tạo. Nhưng **bước
/// tạo đơn commit theo chunk**: lỗi xảy ra sau khi vài chunk đã commit thì các đơn đã tạo KHÔNG
/// bị rollback — lô thành "hoàn tất một phần" (xem `OrderImportBatchProgress.remainingOrders`).
@JsonSerializable()
class OrderImportResult {
  const OrderImportResult({
    required this.fileName,
    required this.sellerId,
    required this.totalRows,
    required this.orderCount,
    required this.okCount,
    required this.errorCount,
    required this.warningCount,
    required this.committed,
    required this.fileErrors,
    required this.orders,
  });

  factory OrderImportResult.fromJson(Map<String, dynamic> json) =>
      _$OrderImportResultFromJson(json);

  final String fileName;
  final String sellerId;
  final int totalRows;
  final int orderCount;
  final int okCount;
  final int errorCount;
  final int warningCount;
  final bool committed;

  /// Lỗi không thuộc đơn nào (VD thiếu cột bắt buộc).
  final List<OrderImportMessage> fileErrors;
  final List<OrderImportOrder> orders;

  Map<String, dynamic> toJson() => _$OrderImportResultToJson(this);
}
