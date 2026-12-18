// Port từ shared/schemas/labor-rate.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../api.dart';

part 'labor_rate_schema.g.dart';

/// Đơn giá giờ **máy**, gắn theo công nghệ. Bỏ trống [technologyId] là đặt đơn giá mặc định
/// của xưởng — công nghệ chưa khai riêng thì dùng số này.
@JsonSerializable(createFactory: false)
class MachineRateInput {
  const MachineRateInput({
    this.technologyId,
    required this.unitPrice,
    this.effectiveFrom,
  });

  final String? technologyId;

  /// Tiền không âm, chuỗi số nguyên ở đơn vị nhỏ nhất.
  final Money unitPrice;

  /// Instant ISO 8601 có `Z`/offset.
  final String? effectiveFrom;

  Map<String, dynamic> toJson() => _$MachineRateInputToJson(this);
}

/// Đơn giá giờ **công**, gắn theo tài khoản nhân viên chứ không theo công nghệ.
@JsonSerializable(createFactory: false)
class UserLaborRateInput {
  const UserLaborRateInput({required this.unitPrice, this.effectiveFrom});

  /// Tiền không âm, chuỗi số nguyên ở đơn vị nhỏ nhất.
  final Money unitPrice;

  /// Instant ISO 8601 có `Z`/offset.
  final String? effectiveFrom;

  Map<String, dynamic> toJson() => _$UserLaborRateInputToJson(this);
}
