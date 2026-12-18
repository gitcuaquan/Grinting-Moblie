// Port các type khai báo ngay trong app/services/ops-log.service.ts.

import 'package:json_annotation/json_annotation.dart';

import 'ops_log.dart';

part 'ops_log_service_types.g.dart';

/// Một ngày có log, kèm số phần tải về (mỗi phần 2000 dòng). Web: `OpsLogDay & { parts }`.
@JsonSerializable()
class OpsLogDayWithParts extends OpsLogDay {
  const OpsLogDayWithParts({
    required super.date,
    required super.count,
    required this.parts,
  });

  factory OpsLogDayWithParts.fromJson(Map<String, dynamic> json) =>
      _$OpsLogDayWithPartsFromJson(json);

  final int parts;

  @override
  Map<String, dynamic> toJson() => _$OpsLogDayWithPartsToJson(this);
}
