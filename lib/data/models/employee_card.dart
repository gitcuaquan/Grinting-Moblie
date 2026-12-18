// Port từ shared/types/employee-card.ts.

import 'package:json_annotation/json_annotation.dart';

part 'employee_card.g.dart';

@JsonEnum(alwaysCreate: true)
enum EmployeeCardStatus {
  active,
  lost,
  revoked,
  @JsonValue('__unknown__')
  unknown,
}

/// Cột sắp xếp của danh sách thẻ. [EmployeeCardSearchParams.orderBy] nhận dạng `field`,
/// `field:asc` hoặc `field:desc` nên giữ `String`; dùng `.name` của enum này để ghép.
@JsonEnum(alwaysCreate: true)
enum EmployeeCardOrderBy { cardCode, status, issuedAt, revokedAt }

@JsonSerializable()
class EmployeeCard {
  const EmployeeCard({
    required this.id,
    required this.userId,
    required this.workshopId,
    required this.cardCode,
    required this.qrPayload,
    required this.status,
    this.replacesCardId,
    this.revokeReason,
    required this.issuedAt,
    this.revokedAt,
  });

  factory EmployeeCard.fromJson(Map<String, dynamic> json) =>
      _$EmployeeCardFromJson(json);

  final String id;
  final String userId;
  final String workshopId;
  final String cardCode;
  final String qrPayload;
  @JsonKey(unknownEnumValue: EmployeeCardStatus.unknown)
  final EmployeeCardStatus status;
  final String? replacesCardId;
  final String? revokeReason;
  final String issuedAt;
  final String? revokedAt;

  Map<String, dynamic> toJson() => _$EmployeeCardToJson(this);
}

@JsonSerializable(createFactory: false)
class EmployeeCardSearchParams {
  const EmployeeCardSearchParams({this.status, this.orderBy, this.fields});

  final EmployeeCardStatus? status;

  /// `SortExpression<EmployeeCardOrderBy>`: VD `issuedAt`, `issuedAt:desc`.
  final String? orderBy;

  /// CSV tên cột camelCase.
  final String? fields;

  Map<String, dynamic> toJson() => _$EmployeeCardSearchParamsToJson(this);
}

@JsonSerializable()
class EmployeeCardScanResult {
  const EmployeeCardScanResult({
    required this.userId,
    required this.fullName,
    required this.cardCode,
    required this.workshopId,
  });

  factory EmployeeCardScanResult.fromJson(Map<String, dynamic> json) =>
      _$EmployeeCardScanResultFromJson(json);

  final String userId;
  final String fullName;
  final String cardCode;
  final String workshopId;

  Map<String, dynamic> toJson() => _$EmployeeCardScanResultToJson(this);
}
