// Port từ shared/types/cost.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'cost.g.dart';

/// Giá vốn ước tính của một dòng đơn. `estTotal = null` nghĩa là còn thiếu định mức — xem
/// `missingNorms`; dòng chưa tính vẫn hiện ra với các số `null`.
///
/// `actTotal` (giá vốn **thực tế**) chưa có cho tới khi chiếc hàng qua QC.
@JsonSerializable()
class OrderItemCost {
  const OrderItemCost({
    required this.orderItemId,
    required this.productSku,
    required this.productName,
    required this.variantSku,
    this.variantName,
    this.optionValues,
    required this.quantity,
    required this.sellingTotal,
    this.estBlankCost,
    this.estMaterialCost,
    this.estProcessingCost,
    this.estTotal,
    required this.missingNorms,
    this.estComputedAt,
    this.actBlankCost,
    this.actMaterialCost,
    this.actMachineCost,
    this.actLaborCost,
    this.actReworkCost,
    this.actTotal,
    required this.missingRates,
    this.actComputedAt,
  });

  factory OrderItemCost.fromJson(Map<String, dynamic> json) =>
      _$OrderItemCostFromJson(json);

  final String orderItemId;
  final String productSku;
  final String productName;
  final String variantSku;

  /// Tên tổ hợp option cho người đọc (`Black/M`); `optionValues` là chính tổ hợp đó.
  final String? variantName;
  final Map<String, String>? optionValues;
  final int quantity;
  final Money sellingTotal;
  final Money? estBlankCost;
  final Money? estMaterialCost;
  final Money? estProcessingCost;
  final Money? estTotal;
  final List<String> missingNorms;
  final String? estComputedAt;
  final Money? actBlankCost;
  final Money? actMaterialCost;
  final Money? actMachineCost;
  final Money? actLaborCost;
  final Money? actReworkCost;
  final Money? actTotal;
  final List<String> missingRates;
  final String? actComputedAt;

  Map<String, dynamic> toJson() => _$OrderItemCostToJson(this);
}

/// Giá vốn của cả đơn.
///
/// Đây là **giá thành trực tiếp** — không gồm khấu hao máy, điện, mặt bằng. BE gửi kèm
/// `costBasis` là câu cảnh báo viết sẵn, màn hình nên hiện nó lên.
///
/// Mã trong `missingNorms`: `position_rate:{vùng}` · `blank_cost` · `material_price:{id}` ·
/// `stitch_count`.
@JsonSerializable()
class OrderCost {
  const OrderCost({
    required this.sellingTotal,
    this.estTotal,
    required this.isComplete,
    required this.missingNorms,
    required this.costBasis,
    required this.items,
  });

  factory OrderCost.fromJson(Map<String, dynamic> json) =>
      _$OrderCostFromJson(json);

  final Money sellingTotal;
  final Money? estTotal;
  final bool isComplete;
  final List<String> missingNorms;
  final String costBasis;
  final List<OrderItemCost> items;

  Map<String, dynamic> toJson() => _$OrderCostToJson(this);
}

/// Hàng đợi việc của quản lý xưởng: dòng đơn còn thiếu định mức để tính được giá vốn.
@JsonSerializable()
class CostNormGap {
  const CostNormGap({
    required this.orderId,
    required this.orderCode,
    required this.orderItemId,
    required this.productSku,
    required this.productName,
    this.variantName,
    this.optionValues,
    required this.missingNorms,
    required this.missingRates,
    this.estComputedAt,
    required this.orderCreatedAt,
  });

  factory CostNormGap.fromJson(Map<String, dynamic> json) =>
      _$CostNormGapFromJson(json);

  final String orderId;
  final String orderCode;
  final String orderItemId;
  final String productSku;
  final String productName;
  final String? variantName;
  final Map<String, String>? optionValues;
  final List<String> missingNorms;
  final List<String> missingRates;
  final String? estComputedAt;
  final String orderCreatedAt;

  Map<String, dynamic> toJson() => _$CostNormGapToJson(this);
}

@JsonSerializable(createFactory: false)
class CostNormGapParams {
  const CostNormGapParams({this.limit});

  /// Mặc định 50, trần 200. Endpoint này không phân trang.
  final int? limit;

  Map<String, dynamic> toJson() => _$CostNormGapParamsToJson(this);
}

/// Một dòng đơn đã có **cả hai** con số: ước tính lúc tạo đơn và thực tế sau khi chạy xong.
///
/// `variance` = thực trừ ước, dương là làm tốn hơn dự tính.
///
/// ⚠️ Đây là **giá thành trực tiếp** — không gồm chi phí sở hữu máy và chi phí chung.
/// `missingRates` không rỗng nghĩa là con số thực đang cộng hụt vì thiếu đơn giá.
@JsonSerializable()
class CostVariance {
  const CostVariance({
    required this.orderId,
    required this.orderCode,
    required this.orderItemId,
    required this.productSku,
    required this.productName,
    this.variantName,
    this.optionValues,
    required this.technologyCode,
    this.difficultyLevel,
    required this.quantity,
    required this.sellingTotal,
    required this.estTotal,
    required this.actTotal,
    required this.variance,
    this.variancePercent,
    this.reworkCost,
    required this.missingRates,
    this.estComputedAt,
    this.actComputedAt,
  });

  factory CostVariance.fromJson(Map<String, dynamic> json) =>
      _$CostVarianceFromJson(json);

  final String orderId;
  final String orderCode;
  final String orderItemId;
  final String productSku;
  final String productName;
  final String? variantName;
  final Map<String, String>? optionValues;
  final String technologyCode;
  final String? difficultyLevel;
  final int quantity;
  final Money sellingTotal;
  final Money estTotal;
  final Money actTotal;
  final Money variance;

  /// Phần trăm chênh lệch.
  final double? variancePercent;
  final Money? reworkCost;
  final List<String> missingRates;
  final String? estComputedAt;
  final String? actComputedAt;

  Map<String, dynamic> toJson() => _$CostVarianceToJson(this);
}

@JsonSerializable(createFactory: false)
class CostVarianceParams extends DateRangeParams {
  const CostVarianceParams({
    super.fromDate,
    super.toDate,
    this.sellerId,
    this.technologyId,
    this.limit,
  });

  final String? sellerId;
  final String? technologyId;

  /// Bỏ trống thì BE lấy 50, trần 200.
  final int? limit;

  @override
  Map<String, dynamic> toJson() => _$CostVarianceParamsToJson(this);
}
