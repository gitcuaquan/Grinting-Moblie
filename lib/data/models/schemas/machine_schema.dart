// Port từ shared/schemas/machine.schema.ts. Đây là chỗ khai DUY NHẤT của `CreateMachineInput`,
// `UpdateMachineInput`, `SetMachineStatusInput` (types/machine.ts cũng khai trùng tên).
//
// Khai máy cho danh mục thiết bị (`/machines`). Máy sản xuất **phải** có công nghệ, tài sản
// xưởng **phải không** có. Gửi sai thì BE trả `technology_required` / `technology_not_allowed`.

import 'package:json_annotation/json_annotation.dart';

import '../machine.dart';

part 'machine_schema.g.dart';

@JsonSerializable(createFactory: false)
class CreateMachineInput {
  const CreateMachineInput({
    required this.machineCode,
    required this.name,
    required this.machineType,
    this.technologyCode = '',
    required this.capacity,
  });

  /// Mã in lên tem QR dán trên máy: 1–32 ký tự, chỉ chữ in hoa, số và dấu gạch nối.
  final String machineCode;

  /// 1–128 ký tự.
  final String name;
  final MachineType machineType;

  /// **Mã** công nghệ (`EMB`). Chuỗi rỗng = chưa chọn; bắt buộc với máy sản xuất và phải bỏ
  /// trống với tài sản.
  final String technologyCode;

  /// Số phôi máy giữ được **cùng lúc**, 1–100.
  final int capacity;

  Map<String, dynamic> toJson() => _$CreateMachineInputToJson(this);
}

/// Dữ liệu form khai máy, cùng hình dạng với [CreateMachineInput].
typedef MachineFormInput = CreateMachineInput;

/// Không có `machineCode`: mã đã in lên tem QR dán trên máy nên BE không cho sửa.
@JsonSerializable(createFactory: false)
class UpdateMachineInput {
  const UpdateMachineInput({
    required this.name,
    required this.machineType,
    this.technologyCode = '',
    required this.capacity,
  });

  final String name;
  final MachineType machineType;
  final String technologyCode;
  final int capacity;

  Map<String, dynamic> toJson() => _$UpdateMachineInputToJson(this);
}

/// Đổi trạng thái thiết bị — khớp CHECK của bảng `machines`.
@JsonSerializable(createFactory: false)
class SetMachineStatusInput {
  const SetMachineStatusInput({required this.status});

  final MachineStatus status;

  Map<String, dynamic> toJson() => _$SetMachineStatusInputToJson(this);
}
