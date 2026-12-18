// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_count_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$OpenStockCountInputItemToJson(
  OpenStockCountInputItem instance,
) => <String, dynamic>{
  'itemKind': _$OpenStockCountInputItemKindEnumMap[instance.itemKind]!,
  'itemId': instance.itemId,
};

const _$OpenStockCountInputItemKindEnumMap = {
  OpenStockCountInputItemKind.product: 'product',
  OpenStockCountInputItemKind.material: 'material',
};

Map<String, dynamic> _$OpenStockCountInputToJson(
  OpenStockCountInput instance,
) => <String, dynamic>{
  'from': instance.from,
  'to': instance.to,
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
};
