// Port từ app/services/role.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/role.dart';
import '../models/schemas/role_schema.dart';

class RoleService {
  const RoleService(this._api);

  final ApiClient _api;

  /// Danh sách vai trò (kèm `permissionCodes` và `assignedUserCount`) theo quyền
  /// `Permission.Manage`.
  Future<List<Role>> getList() {
    return _api.get(
      '/roles',
      decode: (json) => Decoders.list(json, Role.fromJson),
    );
  }

  /// Danh sách vai trò rút gọn (`code`/`name`/`isSystem`) cho ô chọn vai trò của form tài khoản.
  /// Mở cho cả `User.Manage` lẫn `Permission.Manage`.
  Future<List<RoleOption>> getOptions() {
    return _api.get(
      '/roles/options',
      decode: (json) => Decoders.list(json, RoleOption.fromJson),
    );
  }

  /// Chi tiết 1 vai trò theo quyền `Permission.Manage`. 404 nếu [roleId] không tồn tại.
  Future<Role> getById(String roleId) {
    return _api.get(
      '/roles/$roleId',
      decode: (json) => Decoders.object(json, Role.fromJson),
    );
  }

  /// Tạo vai trò tuỳ chỉnh theo quyền `Permission.Manage`. Có thể gán luôn `permissionCodes`
  /// trong CÙNG một transaction. 409 nếu `code` đã tồn tại; 400 `permission_not_found` nếu có
  /// mã quyền không tồn tại (rollback toàn bộ).
  Future<Role> create(CreateRoleInput payload) {
    return _api.post(
      '/roles',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Role.fromJson),
    );
  }

  /// Đổi TÊN vai trò tuỳ chỉnh theo quyền `Permission.Manage`. 403 `system_role_immutable` nếu
  /// là vai trò hệ thống. `code`/`isSystem` không sửa được.
  Future<Role> update(String roleId, UpdateRoleInput payload) {
    return _api.put(
      '/roles/$roleId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Role.fromJson),
    );
  }

  /// Thay toàn bộ gói quyền của vai trò — thay thế hoàn toàn, không cộng dồn. Mảng rỗng nghĩa
  /// là gỡ sạch quyền. Theo quyền `Permission.Manage`. 403 `system_role_immutable` nếu là vai
  /// trò hệ thống.
  Future<Role> setPermissions(String roleId, SetRolePermissionsInput payload) {
    return _api.put(
      '/roles/$roleId/permissions',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Role.fromJson),
    );
  }

  /// Xoá vai trò tuỳ chỉnh theo quyền `Permission.Manage`. 409 nếu là vai trò lõi (`isSystem`)
  /// hoặc còn tài khoản đang gán (`role_in_use`).
  Future<void> remove(String roleId) {
    return _api.delete<void>('/roles/$roleId');
  }
}
