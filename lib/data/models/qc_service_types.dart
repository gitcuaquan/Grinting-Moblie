// Kiểu trả về khai vô danh trong app/services/qc.service.ts.

import 'package:json_annotation/json_annotation.dart';

part 'qc_service_types.g.dart';

/// Kết quả `pass` (`{ unitStatus? } | null`).
@JsonSerializable()
class QcPassResult {
  const QcPassResult({this.unitStatus});

  factory QcPassResult.fromJson(Map<String, dynamic> json) =>
      _$QcPassResultFromJson(json);

  /// Trạng thái chiếc sau khi đạt.
  final String? unitStatus;

  Map<String, dynamic> toJson() => _$QcPassResultToJson(this);
}
