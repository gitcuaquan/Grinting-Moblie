// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CreateCategoryInputToJson(
  CreateCategoryInput instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': ?instance.description,
  'sortOrder': instance.sortOrder,
  'productIds': ?instance.productIds,
};

Map<String, dynamic> _$UpdateCategoryInputToJson(
  UpdateCategoryInput instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': ?instance.description,
  'sortOrder': instance.sortOrder,
};

Map<String, dynamic> _$SetCategoryProductsInputToJson(
  SetCategoryProductsInput instance,
) => <String, dynamic>{'productIds': instance.productIds};
