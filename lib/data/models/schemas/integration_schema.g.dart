// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'integration_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$IssueApiKeyInputToJson(IssueApiKeyInput instance) =>
    <String, dynamic>{'sellerId': instance.sellerId, 'label': ?instance.label};

Map<String, dynamic> _$RevokeApiKeyInputToJson(RevokeApiKeyInput instance) =>
    <String, dynamic>{'reason': instance.reason};

Map<String, dynamic> _$RegisterWebhookInputToJson(
  RegisterWebhookInput instance,
) => <String, dynamic>{
  'sellerId': instance.sellerId,
  'url': instance.url,
  'events': instance.events,
  'label': ?instance.label,
  'isActive': ?instance.isActive,
};

Map<String, dynamic> _$UpdateWebhookInputToJson(UpdateWebhookInput instance) =>
    <String, dynamic>{
      'url': ?instance.url,
      'events': instance.events,
      'isActive': instance.isActive,
      'label': ?instance.label,
      'authType': ?instance.authType,
    };

Map<String, dynamic> _$TestWebhookInputToJson(TestWebhookInput instance) =>
    <String, dynamic>{'url': instance.url};
