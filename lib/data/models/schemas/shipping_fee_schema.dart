// Port từ shared/schemas/shipping-fee.schema.ts.
//
// Shipping fee của V1 (Fix/Freeship/Flat), độc lập hoàn toàn với Carrier/Shipping Line. Tiền
// là CHUỖI số nguyên đơn vị nhỏ nhất (USD cents), không âm.

import 'package:json_annotation/json_annotation.dart';

import '../api.dart';

part 'shipping_fee_schema.g.dart';

/// Phạm vi áp dụng của luật phí ship. Mảng rỗng = không giới hạn theo tiêu chí đó.
@JsonSerializable()
class ShippingFeeScope {
  const ShippingFeeScope({
    this.countryCodes = const [],
    this.stateCodes = const [],
    this.excludeCountryCodes = const [],
    this.excludeStateCodes = const [],
    this.categoryIds = const [],
    this.productIds = const [],
    this.variantIds = const [],
    this.excludeCategoryIds = const [],
    this.excludeProductIds = const [],
    this.excludeVariantIds = const [],
  });

  factory ShippingFeeScope.fromJson(Map<String, dynamic> json) =>
      _$ShippingFeeScopeFromJson(json);

  /// ISO-2 viết hoa, tối đa 100.
  final List<String> countryCodes;

  /// Tối đa 100.
  final List<String> stateCodes;
  final List<String> excludeCountryCodes;
  final List<String> excludeStateCodes;

  /// UUID, tối đa 200 mỗi danh sách.
  final List<String> categoryIds;
  final List<String> productIds;
  final List<String> variantIds;
  final List<String> excludeCategoryIds;
  final List<String> excludeProductIds;
  final List<String> excludeVariantIds;

  Map<String, dynamic> toJson() => _$ShippingFeeScopeToJson(this);
}

/// Cách tính phí, phân biệt theo `type`: `Fix` | `Flat` | `Freeship`.
sealed class ShippingFeeCalculation {
  const ShippingFeeCalculation();

  factory ShippingFeeCalculation.fromJson(Map<String, dynamic> json) {
    switch (json['type']) {
      case 'Fix':
        return ShippingFeeCalculationFix.fromJson(json);
      case 'Flat':
        return ShippingFeeCalculationFlat.fromJson(json);
      case 'Freeship':
        return ShippingFeeCalculationFreeship.fromJson(json);
      default:
        return ShippingFeeCalculationUnknown(json);
    }
  }

  String get type;

  Map<String, dynamic> toJson();
}

/// Giá chiếc đầu + giá mỗi chiếc tiếp theo.
@JsonSerializable()
class ShippingFeeCalculationFix extends ShippingFeeCalculation {
  const ShippingFeeCalculationFix({
    required this.firstPrice,
    required this.nextPrice,
    required this.firstCost,
    required this.nextCost,
  });

  factory ShippingFeeCalculationFix.fromJson(Map<String, dynamic> json) =>
      _$ShippingFeeCalculationFixFromJson(json);

  @override
  String get type => 'Fix';

  final Money firstPrice;
  final Money nextPrice;
  final Money firstCost;
  final Money nextCost;

  @override
  Map<String, dynamic> toJson() => {
    'type': type,
    ..._$ShippingFeeCalculationFixToJson(this),
  };
}

/// Một mức giá cố định.
@JsonSerializable()
class ShippingFeeCalculationFlat extends ShippingFeeCalculation {
  const ShippingFeeCalculationFlat({required this.price, required this.cost});

  factory ShippingFeeCalculationFlat.fromJson(Map<String, dynamic> json) =>
      _$ShippingFeeCalculationFlatFromJson(json);

  @override
  String get type => 'Flat';

  final Money price;
  final Money cost;

  @override
  Map<String, dynamic> toJson() => {
    'type': type,
    ..._$ShippingFeeCalculationFlatToJson(this),
  };
}

/// Kiểu khoảng của Freeship: theo tạm tính (`SubTotal`) hay theo số chiếc (`ItenNumber`,
/// giữ nguyên chính tả của BE).
@JsonEnum(alwaysCreate: true)
enum ShippingFeeRangeType {
  @JsonValue('SubTotal')
  subTotal,
  @JsonValue('ItenNumber')
  itenNumber,
  @JsonValue('__unknown__')
  unknown,
}

/// Miễn phí trong khoảng `[minValue, maxValue]`. Free theo V1 có thể định giá dịch vụ = 0;
/// không ngầm lấy declaredPrice của Carrier.
@JsonSerializable()
class ShippingFeeCalculationFreeship extends ShippingFeeCalculation {
  const ShippingFeeCalculationFreeship({
    required this.rangeType,
    required this.minValue,
    this.maxValue,
    this.price = '0',
    this.cost = '0',
  });

  factory ShippingFeeCalculationFreeship.fromJson(Map<String, dynamic> json) =>
      _$ShippingFeeCalculationFreeshipFromJson(json);

  @override
  String get type => 'Freeship';

  @JsonKey(unknownEnumValue: ShippingFeeRangeType.unknown)
  final ShippingFeeRangeType rangeType;
  final Money minValue;

  /// `null` = không giới hạn trên. Không được nhỏ hơn [minValue].
  @JsonKey(includeIfNull: true)
  final Money? maxValue;
  final Money price;
  final Money cost;

  @override
  Map<String, dynamic> toJson() => {
    'type': type,
    ..._$ShippingFeeCalculationFreeshipToJson(this),
  };
}

/// Nhánh `type` app chưa biết — giữ nguyên JSON gốc.
class ShippingFeeCalculationUnknown extends ShippingFeeCalculation {
  const ShippingFeeCalculationUnknown(this.raw);

  final Map<String, dynamic> raw;

  @override
  String get type => raw['type']?.toString() ?? '';

  @override
  Map<String, dynamic> toJson() => raw;
}

/// Luật phí ship (dạng đã áp default).
@JsonSerializable()
class ShippingFeeRuleInput {
  const ShippingFeeRuleInput({
    required this.serviceCode,
    required this.name,
    this.isActive = true,
    this.priority = 0,
    this.scope = const ShippingFeeScope(),
    required this.calculation,
  });

  factory ShippingFeeRuleInput.fromJson(Map<String, dynamic> json) =>
      _$ShippingFeeRuleInputFromJson(json);

  /// Chữ/số/gạch, 1–64 ký tự.
  final String serviceCode;

  /// 1–200 ký tự.
  final String name;
  final bool isActive;

  /// 0–9999.
  final int priority;
  final ShippingFeeScope scope;
  final ShippingFeeCalculation calculation;

  Map<String, dynamic> toJson() => _$ShippingFeeRuleInputToJson(this);
}

@JsonSerializable()
class ShippingFeeRule extends ShippingFeeRuleInput {
  const ShippingFeeRule({
    required super.serviceCode,
    required super.name,
    super.isActive,
    super.priority,
    super.scope,
    required super.calculation,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ShippingFeeRule.fromJson(Map<String, dynamic> json) =>
      _$ShippingFeeRuleFromJson(json);

  final String id;
  final String createdAt;
  final String updatedAt;

  @override
  Map<String, dynamic> toJson() => _$ShippingFeeRuleToJson(this);
}

/// Báo giá phí ship cho một đơn theo mã.
@JsonSerializable(createFactory: false)
class ShippingFeeQuoteInput {
  const ShippingFeeQuoteInput({required this.orderCode});

  /// 1–80 ký tự.
  final String orderCode;

  Map<String, dynamic> toJson() => _$ShippingFeeQuoteInputToJson(this);
}

@JsonSerializable()
class ShippingFeeQuoteResultMethod {
  const ShippingFeeQuoteResultMethod({
    required this.serviceCode,
    required this.name,
    required this.price,
    required this.cost,
    required this.itemCount,
  });

  factory ShippingFeeQuoteResultMethod.fromJson(Map<String, dynamic> json) =>
      _$ShippingFeeQuoteResultMethodFromJson(json);

  final String serviceCode;
  final String name;
  final Money price;
  final Money cost;
  final int itemCount;

  Map<String, dynamic> toJson() => _$ShippingFeeQuoteResultMethodToJson(this);
}

@JsonSerializable()
class ShippingFeeQuoteResult {
  const ShippingFeeQuoteResult({
    required this.orderCode,
    required this.itemCount,
    required this.subtotal,
    this.countryCode,
    this.stateCode,
    required this.methods,
    this.skippedReason,
  });

  factory ShippingFeeQuoteResult.fromJson(Map<String, dynamic> json) =>
      _$ShippingFeeQuoteResultFromJson(json);

  final String orderCode;
  final int itemCount;
  final Money subtotal;
  final String? countryCode;
  final String? stateCode;
  final List<ShippingFeeQuoteResultMethod> methods;
  final String? skippedReason;

  Map<String, dynamic> toJson() => _$ShippingFeeQuoteResultToJson(this);
}
