// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_fee_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShippingFeeScope _$ShippingFeeScopeFromJson(Map<String, dynamic> json) =>
    ShippingFeeScope(
      countryCodes:
          (json['countryCodes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      stateCodes:
          (json['stateCodes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      excludeCountryCodes:
          (json['excludeCountryCodes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      excludeStateCodes:
          (json['excludeStateCodes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      categoryIds:
          (json['categoryIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      productIds:
          (json['productIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      variantIds:
          (json['variantIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      excludeCategoryIds:
          (json['excludeCategoryIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      excludeProductIds:
          (json['excludeProductIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      excludeVariantIds:
          (json['excludeVariantIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ShippingFeeScopeToJson(ShippingFeeScope instance) =>
    <String, dynamic>{
      'countryCodes': instance.countryCodes,
      'stateCodes': instance.stateCodes,
      'excludeCountryCodes': instance.excludeCountryCodes,
      'excludeStateCodes': instance.excludeStateCodes,
      'categoryIds': instance.categoryIds,
      'productIds': instance.productIds,
      'variantIds': instance.variantIds,
      'excludeCategoryIds': instance.excludeCategoryIds,
      'excludeProductIds': instance.excludeProductIds,
      'excludeVariantIds': instance.excludeVariantIds,
    };

ShippingFeeCalculationFix _$ShippingFeeCalculationFixFromJson(
  Map<String, dynamic> json,
) => ShippingFeeCalculationFix(
  firstPrice: json['firstPrice'] as Money,
  nextPrice: json['nextPrice'] as Money,
  firstCost: json['firstCost'] as Money,
  nextCost: json['nextCost'] as Money,
);

Map<String, dynamic> _$ShippingFeeCalculationFixToJson(
  ShippingFeeCalculationFix instance,
) => <String, dynamic>{
  'firstPrice': instance.firstPrice,
  'nextPrice': instance.nextPrice,
  'firstCost': instance.firstCost,
  'nextCost': instance.nextCost,
};

ShippingFeeCalculationFlat _$ShippingFeeCalculationFlatFromJson(
  Map<String, dynamic> json,
) => ShippingFeeCalculationFlat(
  price: json['price'] as Money,
  cost: json['cost'] as Money,
);

Map<String, dynamic> _$ShippingFeeCalculationFlatToJson(
  ShippingFeeCalculationFlat instance,
) => <String, dynamic>{'price': instance.price, 'cost': instance.cost};

ShippingFeeCalculationFreeship _$ShippingFeeCalculationFreeshipFromJson(
  Map<String, dynamic> json,
) => ShippingFeeCalculationFreeship(
  rangeType: $enumDecode(
    _$ShippingFeeRangeTypeEnumMap,
    json['rangeType'],
    unknownValue: ShippingFeeRangeType.unknown,
  ),
  minValue: json['minValue'] as Money,
  maxValue: json['maxValue'] as Money?,
  price: json['price'] as Money? ?? '0',
  cost: json['cost'] as Money? ?? '0',
);

Map<String, dynamic> _$ShippingFeeCalculationFreeshipToJson(
  ShippingFeeCalculationFreeship instance,
) => <String, dynamic>{
  'rangeType': _$ShippingFeeRangeTypeEnumMap[instance.rangeType]!,
  'minValue': instance.minValue,
  'maxValue': instance.maxValue,
  'price': instance.price,
  'cost': instance.cost,
};

const _$ShippingFeeRangeTypeEnumMap = {
  ShippingFeeRangeType.subTotal: 'SubTotal',
  ShippingFeeRangeType.itenNumber: 'ItenNumber',
  ShippingFeeRangeType.unknown: '__unknown__',
};

ShippingFeeRuleInput _$ShippingFeeRuleInputFromJson(
  Map<String, dynamic> json,
) => ShippingFeeRuleInput(
  serviceCode: json['serviceCode'] as String,
  name: json['name'] as String,
  isActive: json['isActive'] as bool? ?? true,
  priority: (json['priority'] as num?)?.toInt() ?? 0,
  scope: json['scope'] == null
      ? const ShippingFeeScope()
      : ShippingFeeScope.fromJson(json['scope'] as Map<String, dynamic>),
  calculation: ShippingFeeCalculation.fromJson(
    json['calculation'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ShippingFeeRuleInputToJson(
  ShippingFeeRuleInput instance,
) => <String, dynamic>{
  'serviceCode': instance.serviceCode,
  'name': instance.name,
  'isActive': instance.isActive,
  'priority': instance.priority,
  'scope': instance.scope.toJson(),
  'calculation': instance.calculation.toJson(),
};

ShippingFeeRule _$ShippingFeeRuleFromJson(Map<String, dynamic> json) =>
    ShippingFeeRule(
      serviceCode: json['serviceCode'] as String,
      name: json['name'] as String,
      isActive: json['isActive'] as bool? ?? true,
      priority: (json['priority'] as num?)?.toInt() ?? 0,
      scope: json['scope'] == null
          ? const ShippingFeeScope()
          : ShippingFeeScope.fromJson(json['scope'] as Map<String, dynamic>),
      calculation: ShippingFeeCalculation.fromJson(
        json['calculation'] as Map<String, dynamic>,
      ),
      id: json['id'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );

Map<String, dynamic> _$ShippingFeeRuleToJson(ShippingFeeRule instance) =>
    <String, dynamic>{
      'serviceCode': instance.serviceCode,
      'name': instance.name,
      'isActive': instance.isActive,
      'priority': instance.priority,
      'scope': instance.scope.toJson(),
      'calculation': instance.calculation.toJson(),
      'id': instance.id,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

Map<String, dynamic> _$ShippingFeeQuoteInputToJson(
  ShippingFeeQuoteInput instance,
) => <String, dynamic>{'orderCode': instance.orderCode};

ShippingFeeQuoteResultMethod _$ShippingFeeQuoteResultMethodFromJson(
  Map<String, dynamic> json,
) => ShippingFeeQuoteResultMethod(
  serviceCode: json['serviceCode'] as String,
  name: json['name'] as String,
  price: json['price'] as Money,
  cost: json['cost'] as Money,
  itemCount: (json['itemCount'] as num).toInt(),
);

Map<String, dynamic> _$ShippingFeeQuoteResultMethodToJson(
  ShippingFeeQuoteResultMethod instance,
) => <String, dynamic>{
  'serviceCode': instance.serviceCode,
  'name': instance.name,
  'price': instance.price,
  'cost': instance.cost,
  'itemCount': instance.itemCount,
};

ShippingFeeQuoteResult _$ShippingFeeQuoteResultFromJson(
  Map<String, dynamic> json,
) => ShippingFeeQuoteResult(
  orderCode: json['orderCode'] as String,
  itemCount: (json['itemCount'] as num).toInt(),
  subtotal: json['subtotal'] as Money,
  countryCode: json['countryCode'] as String?,
  stateCode: json['stateCode'] as String?,
  methods: (json['methods'] as List<dynamic>)
      .map(
        (e) => ShippingFeeQuoteResultMethod.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  skippedReason: json['skippedReason'] as String?,
);

Map<String, dynamic> _$ShippingFeeQuoteResultToJson(
  ShippingFeeQuoteResult instance,
) => <String, dynamic>{
  'orderCode': instance.orderCode,
  'itemCount': instance.itemCount,
  'subtotal': instance.subtotal,
  'countryCode': ?instance.countryCode,
  'stateCode': ?instance.stateCode,
  'methods': instance.methods.map((e) => e.toJson()).toList(),
  'skippedReason': ?instance.skippedReason,
};
