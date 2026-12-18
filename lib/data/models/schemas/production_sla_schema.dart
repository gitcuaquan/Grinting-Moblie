// Port từ shared/schemas/production-sla.schema.ts.

import 'package:json_annotation/json_annotation.dart';

part 'production_sla_schema.g.dart';

/// Lọc danh sách dòng đơn chậm sản xuất.
@JsonSerializable(createFactory: false)
class LateItemsQuery {
  const LateItemsQuery({this.level, this.page, this.pageSize});

  /// Mức SLA cụ thể (0..4). Bỏ trống thì lấy mọi đơn chậm (mức 1..4).
  final int? level;

  /// Trang hiện tại (bắt đầu từ 1).
  final int? page;

  /// Số lượng mỗi trang (1..200, mặc định 20).
  final int? pageSize;

  Map<String, dynamic> toJson() => _$LateItemsQueryToJson(this);
}
