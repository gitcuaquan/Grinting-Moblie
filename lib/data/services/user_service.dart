// Port từ app/services/user.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/auth.dart';
import '../models/schemas/auth_schema.dart';
import '../models/schemas/user_schema.dart';
import '../models/user.dart';

class UserService {
  const UserService(this._api);

  final ApiClient _api;

  /// Tìm kiếm tài khoản theo quyền `User.Manage`.
  Future<PaginatedData<AuthUser>> search([UserSearchParams? params]) {
    return _api.get(
      '/users',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, AuthUser.fromJson),
    );
  }

  /// Chi tiết tài khoản theo quyền `User.Manage`. 404 nếu [userId] không tồn tại.
  Future<UserDetail> getById(String userId) {
    return _api.get(
      '/users/$userId',
      decode: (json) => Decoders.object(json, UserDetail.fromJson),
    );
  }

  /// Tạo tài khoản mới theo quyền `User.Manage`. Trạng thái ban đầu luôn là "invited".
  /// 409 nếu `email` đã tồn tại.
  Future<UserDetail> create(CreateUserInput payload) {
    return _api.post(
      '/users',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, UserDetail.fromJson),
    );
  }

  /// Cập nhật hồ sơ + vai trò theo quyền `User.Manage`.
  Future<UserDetail> updateProfile(
    String userId,
    UpdateUserProfileInput payload,
  ) {
    return _api.put(
      '/users/$userId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, UserDetail.fromJson),
    );
  }

  /// Đổi trạng thái active/suspended theo quyền `User.Manage`. Chuyển sang suspended sẽ tự động
  /// thu hồi toàn bộ phiên đăng nhập đang sống của tài khoản đó.
  Future<UserDetail> updateStatus(
    String userId,
    UpdateUserStatusInput payload,
  ) {
    return _api.post(
      '/users/$userId/status',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, UserDetail.fromJson),
    );
  }

  /// Set override quyền (grant/deny) cho tài khoản theo quyền `Permission.Manage`.
  Future<UserDetail> setPermissionOverride(
    String userId,
    SetPermissionOverrideInput payload,
  ) {
    return _api.post(
      '/users/$userId/permissions',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, UserDetail.fromJson),
    );
  }

  /// Gỡ override quyền, trả tài khoản về đúng quyền theo role, theo quyền `Permission.Manage`.
  Future<UserDetail> removePermissionOverride(
    String userId,
    String permissionCode,
  ) {
    return _api.delete(
      '/users/$userId/permissions/${Uri.encodeComponent(permissionCode)}',
      decode: (json) => Decoders.object(json, UserDetail.fromJson),
    );
  }

  /// Đặt lại toàn bộ phạm vi xưởng — thay thế hoàn toàn, không cộng thêm.
  /// Theo quyền `Permission.Manage`.
  Future<UserDetail> setWorkshops(
    String userId,
    SetUserWorkshopsInput payload,
  ) {
    return _api.put(
      '/users/$userId/workshops',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, UserDetail.fromJson),
    );
  }

  /// Danh sách phiên đăng nhập còn sống của tài khoản theo quyền `User.Manage`.
  Future<List<UserSession>> getSessions(String userId) {
    return _api.get(
      '/users/$userId/sessions',
      decode: (json) => Decoders.list(json, UserSession.fromJson),
    );
  }

  /// Quản trị đặt lại mật khẩu — mọi phiên của tài khoản đó bị thu hồi.
  Future<void> setPassword(String userId, SetUserPasswordInput payload) {
    return _api.put<void>('/users/$userId/password', body: payload.toJson());
  }

  /// Thu hồi mọi phiên đăng nhập của tài khoản theo quyền `User.Manage`.
  Future<void> revokeSessions(String userId, RevokeUserSessionsInput payload) {
    return _api.delete<void>('/users/$userId/sessions', body: payload.toJson());
  }
}
