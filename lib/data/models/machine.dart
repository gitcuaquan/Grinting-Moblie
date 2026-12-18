// Port từ shared/types/machine.ts.
//
// Danh mục thiết bị của xưởng — **màn dựng xưởng**. Xưởng mới bắt đầu với danh mục rỗng, mà
// chưa khai máy thì không ai check-in được và không ai sản xuất được.
//
// Phần "đang chạy / rảnh" **không** nằm ở đây — xem `MachineWithSession` trong
// `production.dart`, lấy từ `/production/floor`.
//
// `CreateMachineInput`, `UpdateMachineInput`, `SetMachineStatusInput` khai một lần ở
// `schemas/machine_schema.dart`.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'machine.g.dart';

/// `production` là máy chạy hàng, `asset` là tài sản xưởng (bàn cắt, máy nén…).
///
/// Tài sản xưởng **không** vào phiên làm việc: mở phiên trên nó bị chặn
/// `machine_not_production`, nên nút check-in phải ẩn với loại này.
@JsonEnum(alwaysCreate: true)
enum MachineType {
  production,
  asset,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum MachineStatus {
  active,
  maintenance,
  broken,
  retired,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum MachineOrderBy {
  machineCode,
  name,
  machineType,
  status,
  createdAt,
  updatedAt,
}

@JsonSerializable()
class Machine {
  const Machine({
    required this.id,
    required this.machineCode,
    required this.name,
    required this.machineType,
    required this.status,
    this.technologyId,
    this.technologyCode,
    this.technologyName,
    required this.capacity,
    required this.createdAt,
    this.updatedAt,
  });

  factory Machine.fromJson(Map<String, dynamic> json) =>
      _$MachineFromJson(json);

  final String id;

  /// Mã in trên tem QR, dạng `HN-EMB-01`. Tạo xong **không sửa được**.
  final String machineCode;
  final String name;
  @JsonKey(unknownEnumValue: MachineType.unknown)
  final MachineType machineType;
  @JsonKey(unknownEnumValue: MachineStatus.unknown)
  final MachineStatus status;
  final String? technologyId;
  final String? technologyCode;
  final String? technologyName;

  /// Số phôi máy giữ được **cùng lúc**, 1–100. Máy thêu sáu đầu vẫn là 1 vì chỉ căng một chiếc
  /// áo lên khung — khai quá số thật làm giá vốn tính đôi.
  final int capacity;
  final String createdAt;
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$MachineToJson(this);
}

@JsonSerializable(createFactory: false)
class MachineSearchParams extends PaginationParams {
  const MachineSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.machineType,
    this.status,
    this.technologyId,
    this.keyword,
    this.machineCodes,
    this.orderBy,
  });

  final MachineType? machineType;
  final MachineStatus? status;
  final String? technologyId;

  /// Tìm trong mã + tên.
  final String? keyword;

  /// Lặp tham số: `?machineCodes=A&machineCodes=B`.
  final List<String>? machineCodes;

  /// `SortExpression<MachineOrderBy>`: tên cột của [MachineOrderBy], có thể kèm `:asc` / `:desc`.
  final String? orderBy;

  @override
  Map<String, dynamic> toJson() => _$MachineSearchParamsToJson(this);
}
