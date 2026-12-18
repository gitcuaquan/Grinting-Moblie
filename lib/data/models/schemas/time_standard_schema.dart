// Port từ shared/schemas/time-standard.schema.ts.
//
// Định mức THỜI GIAN của `Mặt hàng × Công đoạn` — giây, số nguyên. Tách hẳn định mức TIỀN ở
// `/pricing/norms`.

import 'package:json_annotation/json_annotation.dart';

part 'time_standard_schema.g.dart';

/// Một công đoạn không thể có định mức quá 24 giờ.
const int maxStandardSeconds = 86400;

@JsonSerializable(createFactory: false)
class SetTimeStandardInput {
  const SetTimeStandardInput({
    required this.stepCode,
    required this.standardSeconds,
    this.note,
  });

  /// Mã bước trong `snap_workflow` (VD `EMBROIDERY`) — bền qua các phiên bản quy trình.
  /// 1–64 ký tự.
  final String stepCode;

  /// Giây, 1..[maxStandardSeconds].
  final int standardSeconds;

  /// Tối đa 255 ký tự.
  final String? note;

  Map<String, dynamic> toJson() => _$SetTimeStandardInputToJson(this);
}
