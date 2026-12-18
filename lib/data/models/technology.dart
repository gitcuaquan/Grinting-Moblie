// Port từ shared/types/technology.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'technology.g.dart';

/// Đại lượng quyết định giá của công nghệ.
@JsonEnum(alwaysCreate: true)
enum TechnologyDriverKind {
  @JsonValue('stitch_count')
  stitchCount,
  @JsonValue('print_area')
  printArea,
  @JsonValue('color_count')
  colorCount,
  @JsonValue('position_count')
  positionCount,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum TechnologyOrderBy { code, name, driverKind, createdAt, updatedAt }

@JsonSerializable()
class Technology {
  const Technology({
    required this.id,
    required this.code,
    required this.name,
    required this.driverKind,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Technology.fromJson(Map<String, dynamic> json) =>
      _$TechnologyFromJson(json);

  final String id;
  final String code;
  final String name;
  @JsonKey(unknownEnumValue: TechnologyDriverKind.unknown)
  final TechnologyDriverKind driverKind;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$TechnologyToJson(this);
}

@JsonSerializable(createFactory: false)
class TechnologySearchParams extends SearchParams {
  const TechnologySearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    super.keyword,
    super.fields,
    this.orderBy,
    this.driverKind,
  });

  final TechnologyOrderBy? orderBy;
  final TechnologyDriverKind? driverKind;

  @override
  Map<String, dynamic> toJson() => _$TechnologySearchParamsToJson(this);
}
