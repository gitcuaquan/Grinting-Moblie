// Port từ app/services/machine.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/machine.dart';
import '../models/schemas/machine_schema.dart';

/// Danh mục thiết bị của xưởng (`/machines`) — **khác** `/production/machines/{code}` của
/// `ProductionService.resolveMachine`, vốn chỉ để phân giải một mã QR vừa quét thành máy kèm
/// phiên.
///
/// Đây là màn dựng xưởng: xưởng mới bắt đầu rỗng, chưa khai máy thì không ai check-in được.
class MachineService {
  const MachineService(this._api);

  final ApiClient _api;

  /// Danh sách máy theo quyền `Machine.View`. `machineCodes` gửi thành tham số lặp
  /// (`?machineCodes=A&machineCodes=B`).
  Future<PaginatedData<Machine>> search([MachineSearchParams? params]) {
    return _api.get(
      '/machines',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, Machine.fromJson),
    );
  }

  /// Một thiết bị theo quyền `Machine.View`.
  Future<Machine> getById(String machineId) {
    return _api.get(
      '/machines/$machineId',
      decode: (json) => Decoders.object(json, Machine.fromJson),
    );
  }

  /// Khai máy mới theo quyền `Machine.Manage`. `technologyCode` là **mã** công nghệ, bắt buộc
  /// với máy sản xuất và phải bỏ trống với tài sản xưởng.
  Future<Machine> create(CreateMachineInput payload) {
    return _api.post(
      '/machines',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Machine.fromJson),
    );
  }

  /// Sửa máy theo quyền `Machine.Manage`. Không đổi được `machineCode`.
  Future<Machine> update(String machineId, UpdateMachineInput payload) {
    return _api.put(
      '/machines/$machineId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Machine.fromJson),
    );
  }

  /// Đổi tình trạng máy theo quyền `Machine.Manage`. Đây là tình trạng **thiết bị**
  /// (`active` · `maintenance` · `broken` · `retired`), không phải "đang chạy hay rảnh" — cái đó
  /// đọc ở phiên đang mở.
  Future<Machine> setStatus(String machineId, SetMachineStatusInput payload) {
    return _api.post(
      '/machines/$machineId/status',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Machine.fromJson),
    );
  }

  /// Xoá mềm theo quyền `Machine.Manage`.
  Future<void> remove(String machineId) {
    return _api.delete<void>('/machines/$machineId');
  }
}
