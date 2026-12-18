// Port từ app/services/audit.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/audit.dart';

class AuditService {
  const AuditService(this._api);

  final ApiClient _api;

  /// Nhật ký nghiệp vụ theo quyền `Audit.View`. Trả về theo trang, mới nhất trước.
  /// Tài khoản không phải Admin bị BE ép về xưởng đang làm việc.
  Future<PaginatedData<AuditLog>> search([AuditLogSearchParams? params]) {
    return _api.get(
      '/audit-logs',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, AuditLog.fromJson),
    );
  }

  /// Nhật ký đăng nhập (mật khẩu + quét thẻ) theo quyền `Audit.View`. Phân trang ở server.
  Future<PaginatedData<LoginAudit>> getLogins([LoginAuditParams? params]) {
    return _api.get(
      '/audit-logs/logins',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, LoginAudit.fromJson),
    );
  }

  /// Các lần dịch vụ ngoài gọi webhook về (Lenful Label Services), mới nhất trước.
  Future<PaginatedData<WebhookLog>> getWebhooks([WebhookLogParams? params]) {
    return _api.get(
      '/audit-logs/webhooks',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, WebhookLog.fromJson),
    );
  }
}
