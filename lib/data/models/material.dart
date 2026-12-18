// Port từ shared/types/material.ts.
//
// Vật tư tiêu hao — mỗi bản ghi thuộc đúng một xưởng (QĐ-269), `sku` chỉ duy nhất trong xưởng
// đó. Cùng SKU ở hai xưởng là hai bản ghi độc lập: không gộp, không cache chéo xưởng.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'material.g.dart';

/// Cách xuất vật tư: `backflush` (tự trừ theo sản xuất) hay `manual` (nhặt tay).
@JsonEnum(alwaysCreate: true)
enum MaterialIssueMode {
  backflush,
  manual,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum MaterialOrderBy {
  sku,
  name,
  uom,
  issueMode,
  isActive,
  createdAt,
  updatedAt,
}

@JsonSerializable()
class Material {
  const Material({
    required this.id,
    required this.sku,
    required this.name,
    required this.uom,
    required this.issueMode,
    this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Material.fromJson(Map<String, dynamic> json) =>
      _$MaterialFromJson(json);

  final String id;
  final String sku;
  final String name;
  final String uom;
  @JsonKey(unknownEnumValue: MaterialIssueMode.unknown)
  final MaterialIssueMode issueMode;
  final String? description;
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$MaterialToJson(this);
}

@JsonSerializable(createFactory: false)
class MaterialSearchParams extends SearchParams {
  const MaterialSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    super.keyword,
    super.fields,
    this.orderBy,
    this.issueMode,
    this.isActive,
  });

  final MaterialOrderBy? orderBy;
  final MaterialIssueMode? issueMode;
  final bool? isActive;

  @override
  Map<String, dynamic> toJson() => _$MaterialSearchParamsToJson(this);
}
