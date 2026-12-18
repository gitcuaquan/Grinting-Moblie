// Port từ shared/schemas/error-ledger.schema.ts.
//
// `ErrorPeriodSchema` (chuỗi `YYYY-MM`), `ErrorAllowanceSchema` (`{ allowanceRate }`, 0–100) và
// `ErrorCompensationCloseSchema` (`{ period }`) không export type — service gửi Map literal.

import 'package:json_annotation/json_annotation.dart';

part 'error_ledger_schema.g.dart';

const int errorReviewNoteMax = 500;

/// Regex của kỳ đền bù `YYYY-MM`.
final RegExp errorPeriodPattern = RegExp(r'^\d{4}-(0[1-9]|1[0-2])$');

@JsonEnum(alwaysCreate: true)
enum ErrorReviewAction { confirm, waive }

/// Quản lý xử lý một lỗi trong sổ: **xác nhận** (đúng lỗi, đúng người — tính vào đền bù) hoặc
/// **miễn** (không tính, bắt ghi lý do). Xác nhận lỗi không phải vận chuyển thì BE bắt có lỗi
/// và người chịu — gửi mới hoặc giữ cái đang có.
@JsonSerializable(createFactory: false)
class ErrorReviewInput {
  const ErrorReviewInput({
    required this.action,
    this.failureReasonId,
    this.responsibleUserId,
    this.note,
  });

  final ErrorReviewAction action;
  final String? failureReasonId;
  final String? responsibleUserId;

  /// Tối đa 500 ký tự. Bắt buộc khi `action = waive`.
  final String? note;

  Map<String, dynamic> toJson() => _$ErrorReviewInputToJson(this);
}
