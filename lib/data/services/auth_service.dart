// Port từ app/services/auth.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/auth.dart';
import '../models/auth_service_types.dart';
import '../models/schemas/auth_schema.dart';

/// Cặp hàm chuyển phiên (`createLoginHandoff`, `claimLoginHandoff`) gọi route của server Nuxt
/// ([ApiTarget.local]): BE chưa có luồng đăng nhập bằng QR.
class AuthService {
  const AuthService(this._api);

  final ApiClient _api;

  /// Đăng nhập bằng email + mật khẩu, nhận accessToken. AllowAnonymous.
  Future<VerifySessionData> login(PasswordLoginInput payload) {
    return _api.post(
      '/auth/sessions',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, VerifySessionData.fromJson),
    );
  }

  /// Tự đổi mật khẩu. Phiên đang dùng giữ nguyên, các phiên khác của chính mình bị thu hồi.
  Future<void> changePassword(ChangePasswordInput payload) {
    return _api.put<void>('/auth/password', body: payload.toJson());
  }

  /// Đăng xuất phiên hiện tại.
  Future<void> logout() {
    return _api.delete<void>('/auth/sessions/current');
  }

  /// Hồ sơ + quyền + xưởng của người dùng hiện tại, dùng để khôi phục session khi mở lại app.
  Future<MeData> getMe() {
    return _api.get(
      '/auth/me',
      decode: (json) => Decoders.object(json, MeData.fromJson),
    );
  }

  /// Xin mã cho thiết bị khác quét. Mã chở đúng token của người gọi, không thêm quyền gì.
  Future<LoginHandoffTicket> createLoginHandoff({
    String? workshopId,
    String? workshopCode,
  }) {
    return _api.post(
      '/auth/handoff',
      target: ApiTarget.local,
      body: {'workshopId': ?workshopId, 'workshopCode': ?workshopCode},
      decode: (json) => Decoders.object(json, LoginHandoffTicket.fromJson),
    );
  }

  /// Đổi mã vừa quét lấy phiên. 410 khi mã đã dùng hoặc hết hạn.
  Future<LoginHandoffSession> claimLoginHandoff(String code) {
    return _api.post(
      '/auth/handoff',
      target: ApiTarget.local,
      body: {'code': code},
      decode: (json) => Decoders.object(json, LoginHandoffSession.fromJson),
    );
  }
}
