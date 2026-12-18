// Kiểu trả về khai vô danh trong app/services/error-ledger.service.ts.

import 'package:json_annotation/json_annotation.dart';

part 'error_ledger_service_types.g.dart';

/// Kết quả `setAllowanceRate`.
@JsonSerializable()
class SetAllowanceRateResult {
  const SetAllowanceRateResult({required this.allowanceRate});

  factory SetAllowanceRateResult.fromJson(Map<String, dynamic> json) =>
      _$SetAllowanceRateResultFromJson(json);

  /// Định mức lỗi công ty hỗ trợ, % (0–100).
  final double allowanceRate;

  Map<String, dynamic> toJson() => _$SetAllowanceRateResultToJson(this);
}
