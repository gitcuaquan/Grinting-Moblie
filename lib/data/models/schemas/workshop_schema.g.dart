// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workshop_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CreateWorkshopInputToJson(
  CreateWorkshopInput instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'timeZone': instance.timeZone,
  'currency': _$CurrencyCodeEnumMap[instance.currency]!,
};

const _$CurrencyCodeEnumMap = {
  CurrencyCode.usd: 'USD',
  CurrencyCode.vnd: 'VND',
  CurrencyCode.unknown: '__unknown__',
};

Map<String, dynamic> _$UpdateWorkshopTelegramConfigInputToJson(
  UpdateWorkshopTelegramConfigInput instance,
) => <String, dynamic>{
  'telegramSlaEnabled': ?instance.telegramSlaEnabled,
  'telegramSlaSendTimes': ?instance.telegramSlaSendTimes,
  'telegramChatId': ?instance.telegramChatId,
  'telegramBotToken': ?instance.telegramBotToken,
  'clearBotToken': ?instance.clearBotToken,
};

Map<String, dynamic> _$TestWorkshopTelegramConfigInputToJson(
  TestWorkshopTelegramConfigInput instance,
) => <String, dynamic>{
  'telegramBotToken': ?instance.telegramBotToken,
  'telegramChatId': ?instance.telegramChatId,
};

Map<String, dynamic> _$EnableTelegramTestModeInputToJson(
  EnableTelegramTestModeInput instance,
) => <String, dynamic>{'minutes': instance.minutes};
