// Port từ shared/schemas/integration.schema.ts.

import 'package:json_annotation/json_annotation.dart';

part 'integration_schema.g.dart';

@JsonSerializable(createFactory: false)
class IssueApiKeyInput {
  const IssueApiKeyInput({required this.sellerId, this.label});

  final String sellerId;

  /// Tối đa 120 ký tự.
  final String? label;

  Map<String, dynamic> toJson() => _$IssueApiKeyInputToJson(this);
}

/// Thu hồi bắt buộc nêu lý do — khoá bị cắt giữa chừng thì đối tác phải biết vì sao.
@JsonSerializable(createFactory: false)
class RevokeApiKeyInput {
  const RevokeApiKeyInput({required this.reason});

  /// 1–255 ký tự.
  final String reason;

  Map<String, dynamic> toJson() => _$RevokeApiKeyInputToJson(this);
}

/// Đăng ký endpoint: chỉ cần URL + sự kiện. Không có secret — endpoint mới không ký request.
/// Event code cụ thể (`order.created`…), không phải nhóm; BE chốt danh mục. Kiểm SSRF (https,
/// IP công khai) ở BE.
@JsonSerializable(createFactory: false)
class RegisterWebhookInput {
  const RegisterWebhookInput({
    required this.sellerId,
    required this.url,
    required this.events,
    this.label,
    this.isActive,
  });

  final String sellerId;

  /// URL hợp lệ, tối đa 500 ký tự.
  final String url;

  /// Ít nhất một sự kiện.
  final List<String> events;

  /// Tối đa 120 ký tự.
  final String? label;
  final bool? isActive;

  Map<String, dynamic> toJson() => _$RegisterWebhookInputToJson(this);
}

/// Sửa endpoint: đổi được URL, sự kiện, tên, bật/tắt. [url] bỏ trống thì giữ URL cũ.
@JsonSerializable(createFactory: false)
class UpdateWebhookInput {
  const UpdateWebhookInput({
    this.url,
    required this.events,
    required this.isActive,
    this.label,
    this.authType,
  });

  final String? url;

  /// Ít nhất một sự kiện.
  final List<String> events;
  final bool isActive;

  /// Tối đa 120 ký tự.
  final String? label;

  /// Chỉ nhận `'none'` — tắt ký HMAC của endpoint cũ (một chiều, không bật lại được qua đây).
  final String? authType;

  Map<String, dynamic> toJson() => _$UpdateWebhookInputToJson(this);
}

/// Gửi thử một gói `webhook.test` tới URL đang nhập — dùng được cả trước khi lưu endpoint.
@JsonSerializable(createFactory: false)
class TestWebhookInput {
  const TestWebhookInput({required this.url});

  final String url;

  Map<String, dynamic> toJson() => _$TestWebhookInputToJson(this);
}
