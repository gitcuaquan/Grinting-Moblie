// Port từ shared/schemas/carrier-tracking.schema.ts (phần là payload gửi lên và hằng số).
// Query của `GET /shipping/tracking` phía app là `TrackingScreenQuery` (carrier_tracking.dart).

import 'package:json_annotation/json_annotation.dart';

import '../carrier_tracking.dart';

part 'carrier_tracking_schema.g.dart';

/// Giá trị hợp lệ của bộ lọc `status` (gửi dạng CSV): trạng thái chuẩn hoá + `not_fetched`.
const carrierTrackingFilterStatuses = [
  'label_created',
  'in_warehouse',
  'in_transit',
  'out_for_delivery',
  'delivered',
  'exception',
  'unknown',
  'not_fetched',
];

/// Cột sắp xếp hợp lệ của `sort` (`<field>:<asc|desc>`).
const carrierTrackingSortFields = [
  'labelCreatedAt',
  'inTransitAt',
  'deliveredAt',
  'transitDays',
  'destinationArrivedAt',
];

const carrierTrackingMaxPageSize = 200;
const carrierTrackingMaxRefresh = 50;

/// Trạng thái ghi tay được — không có `unknown` / `not_fetched`.
const carrierTrackingManualStatuses = [
  'label_created',
  'in_warehouse',
  'in_transit',
  'out_for_delivery',
  'delivered',
  'exception',
];

const carrierTrackingManualNoteMax = 500;

/// Body `POST /shipping/tracking/refresh` — 1…50 đơn, server bỏ trùng.
@JsonSerializable(createFactory: false)
class CarrierTrackingRefreshInput {
  const CarrierTrackingRefreshInput({required this.orderIds});

  final List<String> orderIds;

  Map<String, dynamic> toJson() => _$CarrierTrackingRefreshInputToJson(this);
}

/// Body `POST /shipping/tracking/manual-status` — ghi tay trạng thái cho 1…50 đơn.
@JsonSerializable(createFactory: false)
class CarrierTrackingManualStatusInput {
  const CarrierTrackingManualStatusInput({
    required this.orderIds,
    this.status,
    this.note,
  });

  final List<String> orderIds;

  /// `null` = bỏ ghi tay, quay về trạng thái hãng trả.
  @JsonKey(includeIfNull: true)
  final CarrierTrackingManualStatus? status;

  /// Tối đa [carrierTrackingManualNoteMax] ký tự.
  final String? note;

  Map<String, dynamic> toJson() =>
      _$CarrierTrackingManualStatusInputToJson(this);
}
