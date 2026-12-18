// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workshop.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkshopTelegramSettings _$WorkshopTelegramSettingsFromJson(
  Map<String, dynamic> json,
) => WorkshopTelegramSettings(
  workshopId: json['workshopId'] as String,
  telegramSlaEnabled: json['telegramSlaEnabled'] as bool,
  telegramChatId: json['telegramChatId'] as String?,
  hasBotToken: json['hasBotToken'] as bool,
  botTokenMasked: json['botTokenMasked'] as String?,
  telegramSlaSendTimes: (json['telegramSlaSendTimes'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  telegramSlaTestUntil: json['telegramSlaTestUntil'] as String?,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$WorkshopTelegramSettingsToJson(
  WorkshopTelegramSettings instance,
) => <String, dynamic>{
  'workshopId': instance.workshopId,
  'telegramSlaEnabled': instance.telegramSlaEnabled,
  'telegramChatId': ?instance.telegramChatId,
  'hasBotToken': instance.hasBotToken,
  'botTokenMasked': ?instance.botTokenMasked,
  'telegramSlaSendTimes': instance.telegramSlaSendTimes,
  'telegramSlaTestUntil': ?instance.telegramSlaTestUntil,
  'updatedAt': instance.updatedAt,
};

WorkshopTelegramTestResult _$WorkshopTelegramTestResultFromJson(
  Map<String, dynamic> json,
) => WorkshopTelegramTestResult(
  sent: json['sent'] as bool,
  messageId: (json['messageId'] as num?)?.toInt(),
  errorCode: (json['errorCode'] as num?)?.toInt(),
  description: json['description'] as String?,
  botTokenSource: $enumDecode(
    _$WorkshopTelegramTestResultSourceEnumMap,
    json['botTokenSource'],
    unknownValue: WorkshopTelegramTestResultSource.unknown,
  ),
  chatIdSource: $enumDecode(
    _$WorkshopTelegramTestResultSourceEnumMap,
    json['chatIdSource'],
    unknownValue: WorkshopTelegramTestResultSource.unknown,
  ),
  level4Count: (json['level4Count'] as num?)?.toInt(),
);

Map<String, dynamic> _$WorkshopTelegramTestResultToJson(
  WorkshopTelegramTestResult instance,
) => <String, dynamic>{
  'sent': instance.sent,
  'messageId': ?instance.messageId,
  'errorCode': ?instance.errorCode,
  'description': ?instance.description,
  'botTokenSource':
      _$WorkshopTelegramTestResultSourceEnumMap[instance.botTokenSource]!,
  'chatIdSource':
      _$WorkshopTelegramTestResultSourceEnumMap[instance.chatIdSource]!,
  'level4Count': ?instance.level4Count,
};

const _$WorkshopTelegramTestResultSourceEnumMap = {
  WorkshopTelegramTestResultSource.body: 'body',
  WorkshopTelegramTestResultSource.saved: 'saved',
  WorkshopTelegramTestResultSource.unknown: '__unknown__',
};
