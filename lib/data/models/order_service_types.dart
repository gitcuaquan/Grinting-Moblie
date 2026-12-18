// Type khai báo ngay trong app/services/order.service.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'order_service_types.g.dart';

/// File GangSheet cần tải: `preview` (mặc định) hoặc `print` = file nạp máy DTG (.arxp).
@JsonEnum(alwaysCreate: true)
enum DownloadDesignGangSheetFile { preview, print }

/// Kết quả đối soát Carrier gửi lên `reconcileCarrier`.
sealed class ReconcileCarrierInput {
  const ReconcileCarrierInput();

  Map<String, dynamic> toJson();
}

/// Hãng **đã** tạo vận đơn: ghi nhận mã tham chiếu (và tracking nếu có).
@JsonSerializable(createFactory: false)
class ReconcileCarrierConfirmedCreated extends ReconcileCarrierInput {
  const ReconcileCarrierConfirmedCreated({
    required this.evidence,
    required this.externalReference,
    this.trackingNumber,
  });

  final String evidence;
  final String externalReference;
  final String? trackingNumber;

  @override
  Map<String, dynamic> toJson() => {
    'result': 'confirmed_created',
    ..._$ReconcileCarrierConfirmedCreatedToJson(this),
  };
}

/// Hãng **không** tạo vận đơn.
@JsonSerializable(createFactory: false)
class ReconcileCarrierConfirmedNotCreated extends ReconcileCarrierInput {
  const ReconcileCarrierConfirmedNotCreated({required this.evidence});

  final String evidence;

  @override
  Map<String, dynamic> toJson() => {
    'result': 'confirmed_not_created',
    ..._$ReconcileCarrierConfirmedNotCreatedToJson(this),
  };
}

@JsonSerializable()
class ReconcileCarrierResult {
  const ReconcileCarrierResult({required this.orderId, required this.status});

  factory ReconcileCarrierResult.fromJson(Map<String, dynamic> json) =>
      _$ReconcileCarrierResultFromJson(json);

  final String orderId;
  final String status;

  Map<String, dynamic> toJson() => _$ReconcileCarrierResultToJson(this);
}

@JsonSerializable(createFactory: false)
class ChooseCarrierInput {
  const ChooseCarrierInput({
    required this.orderIds,
    required this.carrierId,
    this.serviceCode,
    this.ignoreActive,
  });

  final List<String> orderIds;
  final String carrierId;

  /// Gửi `null` khi hãng tự chọn dịch vụ (VD HPW).
  @JsonKey(includeIfNull: true)
  final String? serviceCode;
  final bool? ignoreActive;

  Map<String, dynamic> toJson() => _$ChooseCarrierInputToJson(this);
}

@JsonSerializable()
class ChooseCarrierResultOrder {
  const ChooseCarrierResultOrder({
    required this.orderId,
    required this.orderCode,
    required this.status,
    required this.message,
    this.trackingNumber,
  });

  factory ChooseCarrierResultOrder.fromJson(Map<String, dynamic> json) =>
      _$ChooseCarrierResultOrderFromJson(json);

  final String orderId;
  final String orderCode;
  final String status;
  final String message;
  final String? trackingNumber;

  Map<String, dynamic> toJson() => _$ChooseCarrierResultOrderToJson(this);
}

@JsonSerializable()
class ChooseCarrierResult {
  const ChooseCarrierResult({
    required this.orders,
    required this.created,
    required this.uncertain,
    required this.rejected,
  });

  factory ChooseCarrierResult.fromJson(Map<String, dynamic> json) =>
      _$ChooseCarrierResultFromJson(json);

  final List<ChooseCarrierResultOrder> orders;

  /// Số đơn tạo thành công.
  final int created;

  /// Số đơn cần đối soát.
  final int uncertain;

  /// Số đơn bị từ chối.
  final int rejected;

  Map<String, dynamic> toJson() => _$ChooseCarrierResultToJson(this);
}

@JsonSerializable()
class RefundShippedResultItem {
  const RefundShippedResultItem({
    required this.itemId,
    required this.refundAmount,
  });

  factory RefundShippedResultItem.fromJson(Map<String, dynamic> json) =>
      _$RefundShippedResultItemFromJson(json);

  final String itemId;
  final Money refundAmount;

  Map<String, dynamic> toJson() => _$RefundShippedResultItemToJson(this);
}

@JsonSerializable()
class RefundShippedResult {
  const RefundShippedResult({required this.refundAmount, required this.items});

  factory RefundShippedResult.fromJson(Map<String, dynamic> json) =>
      _$RefundShippedResultFromJson(json);

  final Money refundAmount;
  final List<RefundShippedResultItem> items;

  Map<String, dynamic> toJson() => _$RefundShippedResultToJson(this);
}

/// File nhãn đã tải lên: gửi `key` làm `labelKey` khi lưu mã theo dõi.
@JsonSerializable()
class UploadManualTrackingLabelResult {
  const UploadManualTrackingLabelResult({required this.key, required this.url});

  factory UploadManualTrackingLabelResult.fromJson(Map<String, dynamic> json) =>
      _$UploadManualTrackingLabelResultFromJson(json);

  final String key;
  final String url;

  Map<String, dynamic> toJson() =>
      _$UploadManualTrackingLabelResultToJson(this);
}

@JsonSerializable(createFactory: false)
class ListImportBatchesParams {
  const ListImportBatchesParams({this.status, this.page, this.pageSize});

  /// Một giá trị của `OrderImportBatchStatus`.
  final String? status;
  final int? page;
  final int? pageSize;

  Map<String, dynamic> toJson() => _$ListImportBatchesParamsToJson(this);
}

@JsonSerializable(createFactory: false)
class GetImportBatchOrdersParams {
  const GetImportBatchOrdersParams({this.page, this.pageSize});

  final int? page;
  final int? pageSize;

  Map<String, dynamic> toJson() => _$GetImportBatchOrdersParamsToJson(this);
}
