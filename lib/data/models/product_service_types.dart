// Type khai báo ngay trong app/services/product.service.ts.

import 'package:json_annotation/json_annotation.dart';

import 'product.dart';

part 'product_service_types.g.dart';

/// Bộ lọc của `exportCatalog` (phần `keyword`, `categoryId`, `isActive` của
/// [ProductSearchParams]).
@JsonSerializable(createFactory: false)
class ExportProductCatalogParams {
  const ExportProductCatalogParams({
    this.keyword,
    this.categoryId,
    this.isActive,
  });

  final String? keyword;
  final String? categoryId;
  final bool? isActive;

  Map<String, dynamic> toJson() => _$ExportProductCatalogParamsToJson(this);
}

/// Tham số của `getVariants`.
@JsonSerializable(createFactory: false)
class GetProductVariantsParams {
  const GetProductVariantsParams({this.isActive, this.orderBy});

  /// Bỏ trống để lấy cả hai.
  final bool? isActive;
  final ProductVariantOrderBy? orderBy;

  Map<String, dynamic> toJson() => _$GetProductVariantsParamsToJson(this);
}
