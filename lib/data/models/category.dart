// Port từ shared/types/category.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';
import 'product.dart';

part 'category.g.dart';

@JsonEnum(alwaysCreate: true)
enum CategoryOrderBy { name, sortOrder, isActive, createdAt, updatedAt }

@JsonSerializable()
class Category {
  const Category({
    required this.id,
    required this.name,
    this.description,
    required this.sortOrder,
    required this.isActive,
    required this.productCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  final String id;
  final String name;
  final String? description;
  final int sortOrder;
  final bool isActive;
  final int productCount;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}

@JsonSerializable()
class CategoryDetail extends Category {
  const CategoryDetail({
    required super.id,
    required super.name,
    super.description,
    required super.sortOrder,
    required super.isActive,
    required super.productCount,
    required super.createdAt,
    required super.updatedAt,
    this.products,
  });

  factory CategoryDetail.fromJson(Map<String, dynamic> json) =>
      _$CategoryDetailFromJson(json);

  /// `[]` khi thư mục trống — cùng hình dạng với item của GET /products.
  final List<ProductResponse>? products;

  @override
  Map<String, dynamic> toJson() => _$CategoryDetailToJson(this);
}

@JsonSerializable(createFactory: false)
class CategorySearchParams extends SearchParams {
  const CategorySearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    super.keyword,
    super.fields,
    this.orderBy,
    this.isActive,
  });

  final CategoryOrderBy? orderBy;
  final bool? isActive;

  @override
  Map<String, dynamic> toJson() => _$CategorySearchParamsToJson(this);
}
