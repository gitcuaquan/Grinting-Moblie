// Port từ shared/types/integration.ts.
//
// Tích hợp cho seller: API key để đối tác đẩy đơn vào, và webhook để hệ thống báo ngược ra.
// API key chỉ hiện **đúng một lần** lúc cấp hoặc xoay — hệ thống chỉ giữ bản băm. Webhook mặc
// định không có secret: khách đưa URL, có sự kiện thì hệ thống POST JSON tới đó.

import 'package:json_annotation/json_annotation.dart';

part 'integration.g.dart';

/// Trạng thái API key: `pending` (đã cấp, chưa gọi lần nào) → `active` → `rotating` (đã
/// xoay, bản cũ còn hiệu lực tới `rotatingUntil`) → `expired`, và `revoked` khi bị thu hồi tay.
typedef ApiKeyStatus = String;

/// `pending` (chờ gửi hoặc đang chờ thử lại) · `delivered` · `failed` (hết lượt thử).
typedef WebhookDeliveryStatus = String;

/// `none` — không ký (mặc định cho endpoint mới). `hmac` — endpoint cũ vẫn được ký
/// `X-Grinting-Signature`. `bearer` — dành chỗ.
@JsonEnum(alwaysCreate: true)
enum WebhookAuthType {
  none,
  hmac,
  bearer,
  @JsonValue('__unknown__')
  unknown,
}

/// [keyPrefix] là phần đầu của khoá, đủ để nhận ra key nào mà không lộ khoá.
/// [isLive] phân biệt khoá chạy thật với khoá thử.
@JsonSerializable()
class ApiKey {
  const ApiKey({
    required this.id,
    required this.sellerId,
    this.sellerName,
    required this.keyPrefix,
    this.label,
    required this.status,
    required this.isLive,
    this.rotatingUntil,
    this.lastUsedAt,
    this.revokedAt,
    this.revokeReason,
    this.createdByName,
    required this.createdAt,
  });

  factory ApiKey.fromJson(Map<String, dynamic> json) => _$ApiKeyFromJson(json);

  final String id;
  final String sellerId;
  final String? sellerName;
  final String keyPrefix;
  final String? label;
  final ApiKeyStatus status;
  final bool isLive;

  /// Hạn chót bản cũ còn dùng được sau khi xoay.
  final String? rotatingUntil;
  final String? lastUsedAt;
  final String? revokedAt;
  final String? revokeReason;
  final String? createdByName;
  final String createdAt;

  Map<String, dynamic> toJson() => _$ApiKeyToJson(this);
}

/// Kết quả cấp hoặc xoay khoá. [plainKey] là **lần duy nhất** khoá hiện ra; [notice] là câu
/// BE viết sẵn nhắc điều đó. [rotatedFrom] là bản cũ đang trong thời gian ân hạn.
@JsonSerializable()
class ApiKeyIssueResult {
  const ApiKeyIssueResult({
    required this.key,
    required this.plainKey,
    this.rotatedFrom,
    required this.notice,
  });

  factory ApiKeyIssueResult.fromJson(Map<String, dynamic> json) =>
      _$ApiKeyIssueResultFromJson(json);

  final ApiKey key;
  final String plainKey;
  final ApiKey? rotatedFrom;
  final String notice;

  Map<String, dynamic> toJson() => _$ApiKeyIssueResultToJson(this);
}

@JsonSerializable()
class WebhookEndpoint {
  const WebhookEndpoint({
    required this.id,
    required this.sellerId,
    this.sellerName,
    required this.url,
    this.label,
    required this.events,
    required this.status,
    required this.authType,
    this.secretRotatingUntil,
    this.lastSuccessAt,
    this.lastFailureAt,
    required this.createdAt,
  });

  factory WebhookEndpoint.fromJson(Map<String, dynamic> json) =>
      _$WebhookEndpointFromJson(json);

  final String id;
  final String sellerId;
  final String? sellerName;
  final String url;

  /// Tên hiển thị của endpoint.
  final String? label;
  final List<String> events;
  final String status;
  @JsonKey(unknownEnumValue: WebhookAuthType.unknown)
  final WebhookAuthType authType;

  /// Chỉ endpoint `hmac`: hạn chót secret cũ sau khi xoay.
  final String? secretRotatingUntil;
  final String? lastSuccessAt;
  final String? lastFailureAt;
  final String createdAt;

  Map<String, dynamic> toJson() => _$WebhookEndpointToJson(this);
}

/// Kết quả xoay secret — chỉ còn cho endpoint `hmac` cũ. [signatureRecipe] là công thức ký
/// BE trả kèm.
@JsonSerializable()
class WebhookSecretResult {
  const WebhookSecretResult({
    required this.endpoint,
    required this.secret,
    this.previousValidUntil,
    required this.signatureRecipe,
  });

  factory WebhookSecretResult.fromJson(Map<String, dynamic> json) =>
      _$WebhookSecretResultFromJson(json);

  final WebhookEndpoint endpoint;
  final String secret;
  final String? previousValidUntil;
  final String signatureRecipe;

  Map<String, dynamic> toJson() => _$WebhookSecretResultToJson(this);
}

/// Một lượt giao webhook. [nextAttemptAt] có giá trị nghĩa là còn lượt thử tự động; `failed`
/// là đã hết lượt và chỉ còn cách bấm gửi lại tay.
///
/// [payload] **chỉ có nội dung ở đường đọc từng lượt** (`getDelivery`); danh sách luôn trả
/// `null` — cố ý, để không kéo theo gói tin của hàng trăm dòng.
@JsonSerializable()
class WebhookDelivery {
  const WebhookDelivery({
    required this.id,
    required this.endpointId,
    this.endpointUrl,
    required this.eventId,
    required this.eventType,
    required this.status,
    required this.attempts,
    this.lastResponseCode,
    this.lastError,
    this.lastAttemptAt,
    this.nextAttemptAt,
    required this.occurredAt,
    required this.createdAt,
    this.requestUrl,
    this.durationMs,
    this.deliveredAt,
    this.orderCode,
    this.partnerOrderNumber,
    this.payload,
    this.responseExcerpt,
  });

  factory WebhookDelivery.fromJson(Map<String, dynamic> json) =>
      _$WebhookDeliveryFromJson(json);

  final String id;
  final String endpointId;
  final String? endpointUrl;
  final String eventId;
  final String eventType;
  final WebhookDeliveryStatus status;
  final int attempts;
  final int? lastResponseCode;
  final String? lastError;
  final String? lastAttemptAt;
  final String? nextAttemptAt;
  final String occurredAt;
  final String createdAt;

  /// URL thực gửi ở lần thử gần nhất — endpoint có thể đã đổi URL sau đó.
  final String? requestUrl;
  final int? durationMs;
  final String? deliveredAt;

  /// Mã đơn của xưởng mà sự kiện nói tới; `null` với sự kiện không gắn đơn (VD `webhook.test`).
  final String? orderCode;

  /// Số đơn bên đối tác của đơn đó.
  final String? partnerOrderNumber;

  /// Nội dung gói tin đã gửi (≤ 4 KB). `null` ở danh sách.
  final String? payload;

  /// Đầu phản hồi (≤ 4 KB).
  final String? responseExcerpt;

  Map<String, dynamic> toJson() => _$WebhookDeliveryToJson(this);
}

/// Kết quả "Test webhook": gửi thử một gói `webhook.test` tới URL, không ghi lịch sử gửi.
/// [error] là mã đã phân loại (`timeout`, `dns_error`, `connection_refused`, `http_4xx`…),
/// không bao giờ là stack hay chi tiết nội bộ.
@JsonSerializable()
class WebhookTestResult {
  const WebhookTestResult({
    required this.ok,
    this.statusCode,
    required this.durationMs,
    this.error,
    required this.message,
  });

  factory WebhookTestResult.fromJson(Map<String, dynamic> json) =>
      _$WebhookTestResultFromJson(json);

  final bool ok;
  final int? statusCode;
  final int durationMs;
  final String? error;
  final String message;

  Map<String, dynamic> toJson() => _$WebhookTestResultToJson(this);
}

@JsonSerializable(createFactory: false)
class ApiKeyParams {
  const ApiKeyParams({this.sellerId});

  final String? sellerId;

  Map<String, dynamic> toJson() => _$ApiKeyParamsToJson(this);
}

@JsonSerializable(createFactory: false)
class WebhookEndpointParams {
  const WebhookEndpointParams({this.sellerId});

  final String? sellerId;

  Map<String, dynamic> toJson() => _$WebhookEndpointParamsToJson(this);
}

@JsonSerializable(createFactory: false)
class WebhookDeliveryParams {
  const WebhookDeliveryParams({
    this.sellerId,
    this.status,
    this.keyword,
    this.limit,
  });

  final String? sellerId;
  final WebhookDeliveryStatus? status;

  /// Mã đơn xưởng hoặc số đơn đối tác.
  final String? keyword;
  final int? limit;

  Map<String, dynamic> toJson() => _$WebhookDeliveryParamsToJson(this);
}
