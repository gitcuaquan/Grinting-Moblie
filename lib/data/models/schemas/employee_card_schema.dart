// Port từ shared/schemas/employee-card.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../employee_card.dart';

part 'employee_card_schema.g.dart';

@JsonSerializable(createFactory: false)
class IssueEmployeeCardInput {
  const IssueEmployeeCardInput({required this.userId});

  /// Nhân viên được cấp thẻ (bắt buộc).
  final String userId;

  Map<String, dynamic> toJson() => _$IssueEmployeeCardInputToJson(this);
}

@JsonSerializable(createFactory: false)
class RevokeEmployeeCardInput {
  const RevokeEmployeeCardInput({required this.status, required this.reason});

  /// Chỉ nhận `lost` hoặc `revoked`.
  final EmployeeCardStatus status;

  /// Lý do bắt buộc, 1–500 ký tự.
  final String reason;

  Map<String, dynamic> toJson() => _$RevokeEmployeeCardInputToJson(this);
}

@JsonSerializable(createFactory: false)
class ReissueEmployeeCardInput {
  const ReissueEmployeeCardInput({required this.reason});

  /// Lý do bắt buộc, 1–500 ký tự.
  final String reason;

  Map<String, dynamic> toJson() => _$ReissueEmployeeCardInputToJson(this);
}

@JsonSerializable(createFactory: false)
class ScanEmployeeCardInput {
  const ScanEmployeeCardInput({required this.qrPayload});

  /// Mã QR, 1–100 ký tự.
  final String qrPayload;

  Map<String, dynamic> toJson() => _$ScanEmployeeCardInputToJson(this);
}
