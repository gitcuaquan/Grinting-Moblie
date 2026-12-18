// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_service_types.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginHandoffTicket _$LoginHandoffTicketFromJson(Map<String, dynamic> json) =>
    LoginHandoffTicket(
      code: json['code'] as String,
      expiresInSeconds: (json['expiresInSeconds'] as num).toInt(),
    );

Map<String, dynamic> _$LoginHandoffTicketToJson(LoginHandoffTicket instance) =>
    <String, dynamic>{
      'code': instance.code,
      'expiresInSeconds': instance.expiresInSeconds,
    };

LoginHandoffSession _$LoginHandoffSessionFromJson(Map<String, dynamic> json) =>
    LoginHandoffSession(
      accessToken: json['accessToken'] as String,
      workshopId: json['workshopId'] as String?,
      workshopCode: json['workshopCode'] as String?,
    );

Map<String, dynamic> _$LoginHandoffSessionToJson(
  LoginHandoffSession instance,
) => <String, dynamic>{
  'accessToken': instance.accessToken,
  'workshopId': ?instance.workshopId,
  'workshopCode': ?instance.workshopCode,
};
