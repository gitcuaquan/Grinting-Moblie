// Port từ shared/types/api.ts: khối tham số dùng chung của endpoint danh sách.
// ApiEnvelope, PaginatedData, Money nằm ở lib/core/api/api_types.dart.

import 'package:json_annotation/json_annotation.dart';

export '../../core/api/api_types.dart' show Money, PaginatedData, ApiEnvelope;

part 'api.g.dart';

/// Khoảng ngày lọc theo `createdAt`: nửa khoảng `[fromDate, toDate)`, hai mốc là instant
/// ISO 8601 có `Z`/offset (không phải ngày trần). "Hết ngày 30/09" là `toDate` = 00:00
/// ngày 01/10 theo giờ **xưởng**.
@JsonSerializable(createFactory: false)
class DateRangeParams {
  const DateRangeParams({this.fromDate, this.toDate});

  /// Tính từ mốc này.
  final String? fromDate;

  /// Không tính mốc này (mốc mở).
  final String? toDate;

  Map<String, dynamic> toJson() => _$DateRangeParamsToJson(this);
}

@JsonSerializable(createFactory: false)
class PaginationParams extends DateRangeParams {
  const PaginationParams({
    super.fromDate,
    super.toDate,
    this.page,
    this.pageSize,
  });

  final int? page;

  /// BE kẹp 1–200, mặc định 20.
  final int? pageSize;

  @override
  Map<String, dynamic> toJson() => _$PaginationParamsToJson(this);
}

/// Tham số tìm kiếm chung. Lớp con thêm bộ lọc riêng và trường `orderBy` theo kiểu của nó
/// (enum khi chỉ nhận tên cột, `String` khi nhận `field:asc|desc`).
@JsonSerializable(createFactory: false)
class SearchParams extends PaginationParams {
  const SearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.keyword,
    this.fields,
  });

  /// Tìm trong mã + tên.
  final String? keyword;

  /// CSV tên cột camelCase — cột không xin sẽ biến mất khỏi JSON (không phải null).
  final String? fields;

  @override
  Map<String, dynamic> toJson() => _$SearchParamsToJson(this);
}
