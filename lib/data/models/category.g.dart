// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  sortOrder: (json['sortOrder'] as num).toInt(),
  isActive: json['isActive'] as bool,
  productCount: (json['productCount'] as num).toInt(),
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': ?instance.description,
  'sortOrder': instance.sortOrder,
  'isActive': instance.isActive,
  'productCount': instance.productCount,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

CategoryDetail _$CategoryDetailFromJson(Map<String, dynamic> json) =>
    CategoryDetail(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      sortOrder: (json['sortOrder'] as num).toInt(),
      isActive: json['isActive'] as bool,
      productCount: (json['productCount'] as num).toInt(),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      products: (json['products'] as List<dynamic>?)
          ?.map((e) => ProductResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoryDetailToJson(CategoryDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': ?instance.description,
      'sortOrder': instance.sortOrder,
      'isActive': instance.isActive,
      'productCount': instance.productCount,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'products': ?instance.products?.map((e) => e.toJson()).toList(),
    };

Map<String, dynamic> _$CategorySearchParamsToJson(
  CategorySearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'keyword': ?instance.keyword,
  'fields': ?instance.fields,
  'orderBy': ?_$CategoryOrderByEnumMap[instance.orderBy],
  'isActive': ?instance.isActive,
};

const _$CategoryOrderByEnumMap = {
  CategoryOrderBy.name: 'name',
  CategoryOrderBy.sortOrder: 'sortOrder',
  CategoryOrderBy.isActive: 'isActive',
  CategoryOrderBy.createdAt: 'createdAt',
  CategoryOrderBy.updatedAt: 'updatedAt',
};
