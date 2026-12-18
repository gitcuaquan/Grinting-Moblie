// Port từ shared/schemas/receivable.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../api.dart';
import '../receivable.dart';

part 'receivable_schema.g.dart';

/// Kế toán ghi tay vào sổ công nợ khách. `amount` ở đơn vị nhỏ nhất của tiền, dạng chuỗi số
/// nguyên:
/// - `payment`: số khách trả, luôn dương (sổ ghi âm — giảm nợ);
/// - `payout`: xưởng chuyển trả khách (khoản hoàn, tiền thừa), luôn dương — đưa số dư âm về 0;
/// - `adjustment`: có dấu, + khách nợ thêm, − giảm nợ, khác 0; bắt ghi lý do;
/// - `opening_balance`: số dư đầu kỳ theo sổ ngoài, có dấu — mỗi khách một lần ở mỗi xưởng.
///
/// Mọi loại trừ `opening_balance` bắt buộc có [note].
@JsonSerializable(createFactory: false)
class ReceivableEntryInput {
  const ReceivableEntryInput({
    required this.entryType,
    required this.amount,
    required this.occurredOn,
    this.note,
  });

  final ReceivableManualEntryType entryType;
  final Money amount;

  /// Ngày dạng `YYYY-MM-DD`.
  final String occurredOn;

  /// Tối đa 500 ký tự.
  final String? note;

  Map<String, dynamic> toJson() => _$ReceivableEntryInputToJson(this);
}
