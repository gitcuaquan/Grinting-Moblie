// Type khai báo ngay trong app/services/gangsheet.service.ts.

import 'package:json_annotation/json_annotation.dart';

part 'gangsheet_service_types.g.dart';

String? _flagToJson(bool? value) => value == true ? '1' : null;

/// Tham số của `getRenderJobs`.
@JsonSerializable(createFactory: false)
class GangSheetRenderJobsParams {
  const GangSheetRenderJobsParams({
    this.status,
    this.orderCode,
    this.current,
    this.rebuildFailed,
    this.fromDate,
    this.toDate,
    this.page,
    this.pageSize,
  });

  final String? status;
  final String? orderCode;

  /// `true` gửi `current=1`: chỉ lượt dựng hiện hành (cùng số với tóm tắt ở màn tấm cụm).
  @JsonKey(toJson: _flagToJson)
  final bool? current;

  /// `true` gửi `rebuildFailed=1`.
  @JsonKey(toJson: _flagToJson)
  final bool? rebuildFailed;
  final String? fromDate;
  final String? toDate;
  final int? page;
  final int? pageSize;

  Map<String, dynamic> toJson() => _$GangSheetRenderJobsParamsToJson(this);
}
