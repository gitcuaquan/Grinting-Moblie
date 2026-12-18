// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$PasswordLoginInputToJson(PasswordLoginInput instance) =>
    <String, dynamic>{'email': instance.email, 'password': instance.password};

Map<String, dynamic> _$ChangePasswordInputToJson(
  ChangePasswordInput instance,
) => <String, dynamic>{
  'currentPassword': instance.currentPassword,
  'newPassword': instance.newPassword,
};

Map<String, dynamic> _$SetUserPasswordInputToJson(
  SetUserPasswordInput instance,
) => <String, dynamic>{'password': instance.password};
