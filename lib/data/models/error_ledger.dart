// Port từ shared/types/error-ledger.ts.
//
// Sổ lỗi chung — màn **Xử Lý Lỗi** `/errors`. Bốn nguồn: thợ báo trên chuyền · QC không đạt ·
// khách báo sau giao do sản xuất · sau giao do vận chuyển. Mọi lỗi chọn trong **Bộ lỗi**; người
// chịu tự gán theo nơi báo, quản lý chỉ xác nhận hoặc miễn. Công ty chỉ chịu lỗi vận chuyển —
// mọi lỗi khác tính vào đền bù tháng của nhân viên.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'error_ledger.g.dart';

@JsonEnum(alwaysCreate: true)
enum ErrorSource {
  production,
  qc,
  @JsonValue('after_ship')
  afterShip,
  @JsonValue('after_ship_shipping')
  afterShipShipping,
  @JsonValue('__unknown__')
  unknown,
}

/// `confirmed` tính vào đền bù (trừ vận chuyển), `waived` miễn — không tính.
@JsonEnum(alwaysCreate: true)
enum ErrorReviewStatus {
  pending,
  confirmed,
  waived,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class ErrorLedgerRow {
  const ErrorLedgerRow({
    required this.reportId,
    required this.source,
    required this.createdAt,
    this.unitCode,
    this.reworkUnitCode,
    required this.orderId,
    required this.orderCode,
    required this.productName,
    required this.variantSku,
    this.printPosition,
    this.stepName,
    this.machineCode,
    this.failureReasonId,
    this.failureReasonLabel,
    this.responsibleUserId,
    this.responsibleName,
    this.reporterName,
    this.note,
    required this.photoUrls,
    required this.reviewStatus,
    this.reviewedByName,
    this.reviewedAt,
    this.reviewNote,
    required this.errorValue,
    required this.isLocked,
  });

  factory ErrorLedgerRow.fromJson(Map<String, dynamic> json) =>
      _$ErrorLedgerRowFromJson(json);

  final String reportId;
  @JsonKey(unknownEnumValue: ErrorSource.unknown)
  final ErrorSource source;
  final String createdAt;

  /// Null với lỗi vận chuyển — khiếu nại theo dòng đơn, không theo chiếc.
  final String? unitCode;
  final String? reworkUnitCode;
  final String orderId;
  final String orderCode;
  final String productName;
  final String variantSku;
  final String? printPosition;
  final String? stepName;
  final String? machineCode;
  final String? failureReasonId;

  /// Nhãn lỗi chụp lúc ghi. Null: QC không đạt chưa xác định lỗi.
  final String? failureReasonLabel;

  /// Người chịu. Null: lỗi vận chuyển, hoặc QC không đạt chưa rõ vùng.
  final String? responsibleUserId;
  final String? responsibleName;
  final String? reporterName;
  final String? note;
  final List<String> photoUrls;
  @JsonKey(unknownEnumValue: ErrorReviewStatus.unknown)
  final ErrorReviewStatus reviewStatus;
  final String? reviewedByName;
  final String? reviewedAt;
  final String? reviewNote;

  /// Giá phôi + vật tư của chiếc hỏng, chốt lúc ghi.
  final Money errorValue;

  /// Tháng của lỗi đã chốt đền bù — không sửa được nữa.
  final bool isLocked;

  Map<String, dynamic> toJson() => _$ErrorLedgerRowToJson(this);
}

@JsonSerializable(createFactory: false)
class ErrorLedgerParams extends PaginationParams {
  const ErrorLedgerParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.status,
    this.sources,
    this.responsibleId,
  });

  final ErrorReviewStatus? status;

  /// Gửi thành khoá lặp lại.
  final List<ErrorSource>? sources;
  final String? responsibleId;

  @override
  Map<String, dynamic> toJson() => _$ErrorLedgerParamsToJson(this);
}

/// Trang sổ lỗi, kèm số lỗi chờ xác nhận.
class ErrorLedgerList extends PaginatedData<ErrorLedgerRow> {
  const ErrorLedgerList({
    required super.items,
    required super.page,
    required super.pageSize,
    required super.totalCount,
    required super.totalPages,
    required this.pendingCount,
  });

  factory ErrorLedgerList.fromJson(Map<String, dynamic> json) {
    final page = PaginatedData.fromJson(json, ErrorLedgerRow.fromJson);
    return ErrorLedgerList(
      items: page.items,
      page: page.page,
      pageSize: page.pageSize,
      totalCount: page.totalCount,
      totalPages: page.totalPages,
      pendingCount: (json['pendingCount'] as num?)?.toInt() ?? 0,
    );
  }

  /// Số lỗi chờ xác nhận trong khoảng (mọi nguồn) — badge của tab.
  final int pendingCount;
}

/// Nhân viên của xưởng — chọn người chịu khi xác nhận.
@JsonSerializable()
class ErrorPerson {
  const ErrorPerson({required this.userId, required this.name});

  factory ErrorPerson.fromJson(Map<String, dynamic> json) =>
      _$ErrorPersonFromJson(json);

  final String userId;
  final String name;

  Map<String, dynamic> toJson() => _$ErrorPersonToJson(this);
}

/// Một người trong kỳ đền bù: lỗi đã xác nhận, % giá trị lỗi trong tổng, tiền phải đền.
@JsonSerializable()
class ErrorCompensationLine {
  const ErrorCompensationLine({
    required this.userId,
    required this.name,
    required this.errorCount,
    required this.errorValue,
    required this.sharePercent,
    required this.amount,
  });

  factory ErrorCompensationLine.fromJson(Map<String, dynamic> json) =>
      _$ErrorCompensationLineFromJson(json);

  final String userId;
  final String name;
  final int errorCount;
  final Money errorValue;

  /// %.
  final double sharePercent;
  final Money amount;

  Map<String, dynamic> toJson() => _$ErrorCompensationLineToJson(this);
}

/// Kỳ đền bù một tháng. Đã chốt thì đọc ảnh chụp lúc chốt; chưa chốt thì tính trực tiếp.
///
/// `compensationValue = max(0, errorValue − issuedValue × allowanceRate%)`, chia theo % giá trị
/// lỗi từng người.
@JsonSerializable()
class ErrorCompensation {
  const ErrorCompensation({
    required this.period,
    required this.allowanceRate,
    required this.issuedValue,
    required this.errorValue,
    this.errorRate,
    required this.compensationValue,
    required this.pendingCount,
    required this.unassignedCount,
    required this.isClosed,
    this.closedByName,
    this.closedAt,
    required this.isEnded,
    required this.lines,
  });

  factory ErrorCompensation.fromJson(Map<String, dynamic> json) =>
      _$ErrorCompensationFromJson(json);

  /// `YYYY-MM`.
  final String period;

  /// Định mức lỗi công ty hỗ trợ, % (0–100).
  final double allowanceRate;

  /// Tổng tiền xuất kho cho sản xuất (phôi + vật tư) trong tháng, trừ phiếu đảo.
  final Money issuedValue;

  /// Tổng giá trị lỗi đã xác nhận của nhân viên trong tháng.
  final Money errorValue;

  /// Tỷ lệ lỗi thực tế, %; null khi tháng chưa xuất kho.
  final double? errorRate;
  final Money compensationValue;

  /// Lỗi (trừ vận chuyển) còn chờ xác nhận trong tháng — còn thì chưa chốt được kỳ.
  final int pendingCount;

  /// Lỗi đã xác nhận nhưng chưa có người chịu — còn thì chưa chốt được kỳ.
  final int unassignedCount;
  final bool isClosed;
  final String? closedByName;
  final String? closedAt;

  /// Tháng đã hết — chỉ chốt được tháng đã qua.
  final bool isEnded;
  final List<ErrorCompensationLine> lines;

  Map<String, dynamic> toJson() => _$ErrorCompensationToJson(this);
}
