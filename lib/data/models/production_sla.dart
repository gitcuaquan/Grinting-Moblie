// Port từ shared/types/productionSla.ts.

import 'package:json_annotation/json_annotation.dart';

part 'production_sla.g.dart';

/// Mức cảnh báo SLA: 0 (bình thường), 1 (vàng), 2 (tím), 3 (đỏ), 4 (đỏ đậm - nghiêm trọng).
typedef ProductionSlaLevel = int;

/// Ngưỡng giờ cho từng mức SLA.
@JsonSerializable()
class ProductionSlaThresholds {
  const ProductionSlaThresholds({
    required this.level1Hours,
    required this.level2Hours,
    required this.level3Hours,
    required this.level4Hours,
  });

  factory ProductionSlaThresholds.fromJson(Map<String, dynamic> json) =>
      _$ProductionSlaThresholdsFromJson(json);

  /// Mức 1 (Vàng): từ 2 ngày (mặc định 48 giờ).
  final int level1Hours;

  /// Mức 2 (Tím): từ 3 đến dưới 5 ngày (mặc định 72 giờ).
  final int level2Hours;

  /// Mức 3 (Đỏ): từ 5 đến dưới 6 ngày (mặc định 120 giờ).
  final int level3Hours;

  /// Mức 4 (Đỏ đậm): từ ngày 6 trở đi (mặc định 144 giờ).
  final int level4Hours;

  Map<String, dynamic> toJson() => _$ProductionSlaThresholdsToJson(this);
}

/// Chi tiết dòng đơn chậm sản xuất.
@JsonSerializable()
class ProductionSlaLateItem {
  const ProductionSlaLateItem({
    required this.id,
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.orderCreatedAt,
    required this.orderStatus,
    required this.lineSequence,
    required this.productName,
    this.variantName,
    this.productImageUrl,
    required this.quantity,
    required this.status,
    required this.ageHours,
    required this.ageDays,
    required this.slaLevel,
    this.productionDoneAt,
  });

  factory ProductionSlaLateItem.fromJson(Map<String, dynamic> json) =>
      _$ProductionSlaLateItemFromJson(json);

  final String id;
  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final String orderCreatedAt;
  final String orderStatus;
  final int lineSequence;
  final String productName;
  final String? variantName;
  final String? productImageUrl;
  final int quantity;
  final String status;

  /// Tuổi dòng đơn tính bằng giờ.
  final num ageHours;

  /// Tuổi dòng đơn tính bằng ngày.
  final num ageDays;

  /// 0..4, xem [ProductionSlaLevel].
  final ProductionSlaLevel slaLevel;
  final String? productionDoneAt;

  Map<String, dynamic> toJson() => _$ProductionSlaLateItemToJson(this);
}

/// Tổng hợp số đơn chậm theo mức SLA cho dashboard và badge.
@JsonSerializable()
class ProductionSlaSummary {
  const ProductionSlaSummary({
    required this.level0Count,
    required this.level1Count,
    required this.level2Count,
    required this.level3Count,
    required this.level4Count,
    required this.totalLateOrders,
    required this.totalOpenOrders,
  });

  factory ProductionSlaSummary.fromJson(Map<String, dynamic> json) =>
      _$ProductionSlaSummaryFromJson(json);

  /// Mức 0: Bình thường (< 2 ngày).
  final int level0Count;

  /// Mức 1 (Vàng): Cảnh báo sớm (từ 2 ngày, >= 48h).
  final int level1Count;

  /// Mức 2 (Tím): Chậm cần đốc (3-4 ngày, >= 72h).
  final int level2Count;

  /// Mức 3 (Đỏ): Quá hạn SLA (5 ngày, >= 120h).
  final int level3Count;

  /// Mức 4 (Đỏ đậm): Nghiêm trọng (từ ngày 6, >= 144h).
  final int level4Count;

  /// Tổng số đơn có cảnh báo chậm (mức 1..4).
  final int totalLateOrders;

  /// Tổng số đơn đang mở trong sản xuất (mức 0..4).
  final int totalOpenOrders;

  Map<String, dynamic> toJson() => _$ProductionSlaSummaryToJson(this);
}
