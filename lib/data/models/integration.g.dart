// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'integration.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiKey _$ApiKeyFromJson(Map<String, dynamic> json) => ApiKey(
  id: json['id'] as String,
  sellerId: json['sellerId'] as String,
  sellerName: json['sellerName'] as String?,
  keyPrefix: json['keyPrefix'] as String,
  label: json['label'] as String?,
  status: json['status'] as ApiKeyStatus,
  isLive: json['isLive'] as bool,
  rotatingUntil: json['rotatingUntil'] as String?,
  lastUsedAt: json['lastUsedAt'] as String?,
  revokedAt: json['revokedAt'] as String?,
  revokeReason: json['revokeReason'] as String?,
  createdByName: json['createdByName'] as String?,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$ApiKeyToJson(ApiKey instance) => <String, dynamic>{
  'id': instance.id,
  'sellerId': instance.sellerId,
  'sellerName': ?instance.sellerName,
  'keyPrefix': instance.keyPrefix,
  'label': ?instance.label,
  'status': instance.status,
  'isLive': instance.isLive,
  'rotatingUntil': ?instance.rotatingUntil,
  'lastUsedAt': ?instance.lastUsedAt,
  'revokedAt': ?instance.revokedAt,
  'revokeReason': ?instance.revokeReason,
  'createdByName': ?instance.createdByName,
  'createdAt': instance.createdAt,
};

ApiKeyIssueResult _$ApiKeyIssueResultFromJson(Map<String, dynamic> json) =>
    ApiKeyIssueResult(
      key: ApiKey.fromJson(json['key'] as Map<String, dynamic>),
      plainKey: json['plainKey'] as String,
      rotatedFrom: json['rotatedFrom'] == null
          ? null
          : ApiKey.fromJson(json['rotatedFrom'] as Map<String, dynamic>),
      notice: json['notice'] as String,
    );

Map<String, dynamic> _$ApiKeyIssueResultToJson(ApiKeyIssueResult instance) =>
    <String, dynamic>{
      'key': instance.key.toJson(),
      'plainKey': instance.plainKey,
      'rotatedFrom': ?instance.rotatedFrom?.toJson(),
      'notice': instance.notice,
    };

WebhookEndpoint _$WebhookEndpointFromJson(Map<String, dynamic> json) =>
    WebhookEndpoint(
      id: json['id'] as String,
      sellerId: json['sellerId'] as String,
      sellerName: json['sellerName'] as String?,
      url: json['url'] as String,
      label: json['label'] as String?,
      events: (json['events'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      status: json['status'] as String,
      authType: $enumDecode(
        _$WebhookAuthTypeEnumMap,
        json['authType'],
        unknownValue: WebhookAuthType.unknown,
      ),
      secretRotatingUntil: json['secretRotatingUntil'] as String?,
      lastSuccessAt: json['lastSuccessAt'] as String?,
      lastFailureAt: json['lastFailureAt'] as String?,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$WebhookEndpointToJson(WebhookEndpoint instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sellerId': instance.sellerId,
      'sellerName': ?instance.sellerName,
      'url': instance.url,
      'label': ?instance.label,
      'events': instance.events,
      'status': instance.status,
      'authType': _$WebhookAuthTypeEnumMap[instance.authType]!,
      'secretRotatingUntil': ?instance.secretRotatingUntil,
      'lastSuccessAt': ?instance.lastSuccessAt,
      'lastFailureAt': ?instance.lastFailureAt,
      'createdAt': instance.createdAt,
    };

const _$WebhookAuthTypeEnumMap = {
  WebhookAuthType.none: 'none',
  WebhookAuthType.hmac: 'hmac',
  WebhookAuthType.bearer: 'bearer',
  WebhookAuthType.unknown: '__unknown__',
};

WebhookSecretResult _$WebhookSecretResultFromJson(Map<String, dynamic> json) =>
    WebhookSecretResult(
      endpoint: WebhookEndpoint.fromJson(
        json['endpoint'] as Map<String, dynamic>,
      ),
      secret: json['secret'] as String,
      previousValidUntil: json['previousValidUntil'] as String?,
      signatureRecipe: json['signatureRecipe'] as String,
    );

Map<String, dynamic> _$WebhookSecretResultToJson(
  WebhookSecretResult instance,
) => <String, dynamic>{
  'endpoint': instance.endpoint.toJson(),
  'secret': instance.secret,
  'previousValidUntil': ?instance.previousValidUntil,
  'signatureRecipe': instance.signatureRecipe,
};

WebhookDelivery _$WebhookDeliveryFromJson(Map<String, dynamic> json) =>
    WebhookDelivery(
      id: json['id'] as String,
      endpointId: json['endpointId'] as String,
      endpointUrl: json['endpointUrl'] as String?,
      eventId: json['eventId'] as String,
      eventType: json['eventType'] as String,
      status: json['status'] as WebhookDeliveryStatus,
      attempts: (json['attempts'] as num).toInt(),
      lastResponseCode: (json['lastResponseCode'] as num?)?.toInt(),
      lastError: json['lastError'] as String?,
      lastAttemptAt: json['lastAttemptAt'] as String?,
      nextAttemptAt: json['nextAttemptAt'] as String?,
      occurredAt: json['occurredAt'] as String,
      createdAt: json['createdAt'] as String,
      requestUrl: json['requestUrl'] as String?,
      durationMs: (json['durationMs'] as num?)?.toInt(),
      deliveredAt: json['deliveredAt'] as String?,
      orderCode: json['orderCode'] as String?,
      partnerOrderNumber: json['partnerOrderNumber'] as String?,
      payload: json['payload'] as String?,
      responseExcerpt: json['responseExcerpt'] as String?,
    );

Map<String, dynamic> _$WebhookDeliveryToJson(WebhookDelivery instance) =>
    <String, dynamic>{
      'id': instance.id,
      'endpointId': instance.endpointId,
      'endpointUrl': ?instance.endpointUrl,
      'eventId': instance.eventId,
      'eventType': instance.eventType,
      'status': instance.status,
      'attempts': instance.attempts,
      'lastResponseCode': ?instance.lastResponseCode,
      'lastError': ?instance.lastError,
      'lastAttemptAt': ?instance.lastAttemptAt,
      'nextAttemptAt': ?instance.nextAttemptAt,
      'occurredAt': instance.occurredAt,
      'createdAt': instance.createdAt,
      'requestUrl': ?instance.requestUrl,
      'durationMs': ?instance.durationMs,
      'deliveredAt': ?instance.deliveredAt,
      'orderCode': ?instance.orderCode,
      'partnerOrderNumber': ?instance.partnerOrderNumber,
      'payload': ?instance.payload,
      'responseExcerpt': ?instance.responseExcerpt,
    };

WebhookTestResult _$WebhookTestResultFromJson(Map<String, dynamic> json) =>
    WebhookTestResult(
      ok: json['ok'] as bool,
      statusCode: (json['statusCode'] as num?)?.toInt(),
      durationMs: (json['durationMs'] as num).toInt(),
      error: json['error'] as String?,
      message: json['message'] as String,
    );

Map<String, dynamic> _$WebhookTestResultToJson(WebhookTestResult instance) =>
    <String, dynamic>{
      'ok': instance.ok,
      'statusCode': ?instance.statusCode,
      'durationMs': instance.durationMs,
      'error': ?instance.error,
      'message': instance.message,
    };

Map<String, dynamic> _$ApiKeyParamsToJson(ApiKeyParams instance) =>
    <String, dynamic>{'sellerId': ?instance.sellerId};

Map<String, dynamic> _$WebhookEndpointParamsToJson(
  WebhookEndpointParams instance,
) => <String, dynamic>{'sellerId': ?instance.sellerId};

Map<String, dynamic> _$WebhookDeliveryParamsToJson(
  WebhookDeliveryParams instance,
) => <String, dynamic>{
  'sellerId': ?instance.sellerId,
  'status': ?instance.status,
  'keyword': ?instance.keyword,
  'limit': ?instance.limit,
};
