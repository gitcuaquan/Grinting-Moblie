// Port từ shared/schemas/common.schema.ts (phần là payload gửi lên).
//
// Các schema còn lại bên web chỉ là bộ kiểm tra lúc chạy, không phải payload riêng:
// - `MoneySchema`, `NonNegativeMoneySchema`: field tiền gửi lên dùng `Money` (chuỗi số nguyên ở
//   đơn vị nhỏ nhất, không âm với `NonNegative…`), import từ `api.dart`.
// - `IsoInstantSchema`: field `String` chứa instant ISO 8601 có `Z`/offset (không nhận ngày trần).
// - `DateRangeQuerySchema` (`fromDate < toDate`): đã có `DateRangeParams` trong `api.dart`.

import 'package:json_annotation/json_annotation.dart';

part 'common_schema.g.dart';

/// Payload bật/tắt dùng chung cho các endpoint `POST .../status`.
@JsonSerializable(createFactory: false)
class SetActiveStatusInput {
  const SetActiveStatusInput({required this.isActive});

  final bool isActive;

  Map<String, dynamic> toJson() => _$SetActiveStatusInputToJson(this);
}
