// Port từ app/services/integration.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/integration.dart';
import '../models/schemas/integration_schema.dart';

/// API key và webhook của seller, tất cả theo quyền `Seller.Token`.
///
/// API key chỉ trả về **đúng một lần** lúc cấp hoặc xoay; hệ thống chỉ giữ bản băm. Màn hình
/// phải cho copy ngay tại chỗ vì không có đường đọc lại. Webhook không có secret.
class IntegrationService {
  const IntegrationService(this._api);

  final ApiClient _api;

  /// Danh sách API key, không phân trang. Bỏ trống `sellerId` thì lấy của mọi seller.
  Future<List<ApiKey>> getApiKeys([ApiKeyParams? params]) {
    return _api.get(
      '/integrations/api-keys',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, ApiKey.fromJson),
    );
  }

  /// Cấp khoá mới. Response mang `plainKey` — lần duy nhất khoá hiện ra.
  Future<ApiKeyIssueResult> issueApiKey(IssueApiKeyInput payload) {
    return _api.post(
      '/integrations/api-keys',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ApiKeyIssueResult.fromJson),
    );
  }

  /// Xoay khoá: cấp bản mới và đặt bản cũ sang `rotating` — bản cũ còn gọi được tới
  /// `rotatingUntil` (ân hạn 7 ngày) để đối tác kịp đổi, sau đó tự hết hạn.
  Future<ApiKeyIssueResult> rotateApiKey(String keyId) {
    return _api.post(
      '/integrations/api-keys/$keyId/rotate',
      decode: (json) => Decoders.object(json, ApiKeyIssueResult.fromJson),
    );
  }

  /// Thu hồi khoá **ngay lập tức**, không có ân hạn. Bắt buộc nêu lý do vì đối tác sẽ mất
  /// đường gọi giữa chừng.
  Future<ApiKey> revokeApiKey(String keyId, RevokeApiKeyInput payload) {
    return _api.post(
      '/integrations/api-keys/$keyId/revoke',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ApiKey.fromJson),
    );
  }

  /// Một API key theo quyền `Seller.Token` — cùng shape với phần tử của [getApiKeys].
  Future<ApiKey> getApiKey(String keyId) {
    return _api.get(
      '/integrations/api-keys/$keyId',
      decode: (json) => Decoders.object(json, ApiKey.fromJson),
    );
  }

  /// Danh sách webhook endpoint, không phân trang.
  Future<List<WebhookEndpoint>> getWebhooks([WebhookEndpointParams? params]) {
    return _api.get(
      '/integrations/webhooks',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, WebhookEndpoint.fromJson),
    );
  }

  /// Đăng ký endpoint mới — chỉ cần URL + sự kiện, không có secret.
  Future<WebhookEndpoint> registerWebhook(RegisterWebhookInput payload) {
    return _api.post(
      '/integrations/webhooks',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, WebhookEndpoint.fromJson),
    );
  }

  /// Sửa URL, sự kiện, tên và bật/tắt endpoint. Tắt endpoint dừng luôn các lượt đang chờ thử
  /// lại.
  Future<WebhookEndpoint> updateWebhook(
    String endpointId,
    UpdateWebhookInput payload,
  ) {
    return _api.put(
      '/integrations/webhooks/$endpointId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, WebhookEndpoint.fromJson),
    );
  }

  /// Gửi thử gói `webhook.test` tới URL (dùng được trước khi lưu). Endpoint lỗi vẫn trả về
  /// bình thường với `ok: false` — đọc `message` để hiện cho người dùng.
  Future<WebhookTestResult> testWebhook(TestWebhookInput payload) {
    return _api.post(
      '/integrations/webhooks/test',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, WebhookTestResult.fromJson),
    );
  }

  /// Xoá endpoint — từ lúc đó seller không nhận được event nào nữa.
  Future<void> deleteWebhook(String endpointId) {
    return _api.delete('/integrations/webhooks/$endpointId');
  }

  /// Một webhook endpoint theo quyền `Seller.Token` — cùng shape với phần tử của
  /// [getWebhooks].
  Future<WebhookEndpoint> getWebhook(String endpointId) {
    return _api.get(
      '/integrations/webhooks/$endpointId',
      decode: (json) => Decoders.object(json, WebhookEndpoint.fromJson),
    );
  }

  /// Một lượt giao webhook theo quyền `Seller.Token`. Khác danh sách đúng một chỗ: **`payload`
  /// có nội dung**, còn danh sách luôn trả `null`.
  Future<WebhookDelivery> getDelivery(String deliveryId) {
    return _api.get(
      '/integrations/webhooks/deliveries/$deliveryId',
      decode: (json) => Decoders.object(json, WebhookDelivery.fromJson),
    );
  }

  /// Lịch sử gửi webhook, mới nhất trước. Lọc theo seller và theo trạng thái.
  Future<List<WebhookDelivery>> getDeliveries([WebhookDeliveryParams? params]) {
    return _api.get(
      '/integrations/webhooks/deliveries',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, WebhookDelivery.fromJson),
    );
  }

  /// Gửi lại một lần giao thất bại. Chỉ bản ghi `failed` mới gửi lại được — bản còn lượt thử
  /// tự động thì hệ thống tự lo.
  Future<WebhookDelivery> retryDelivery(String deliveryId) {
    return _api.post(
      '/integrations/webhooks/deliveries/$deliveryId/retry',
      decode: (json) => Decoders.object(json, WebhookDelivery.fromJson),
    );
  }
}
