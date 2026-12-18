// Port các type khai báo trong app/services/auth.service.ts.

import 'package:json_annotation/json_annotation.dart';

part 'auth_service_types.g.dart';

/// Mã ngắn để QR đăng nhập không phải chở cả accessToken.
@JsonSerializable()
class LoginHandoffTicket {
  const LoginHandoffTicket({
    required this.code,
    required this.expiresInSeconds,
  });

  factory LoginHandoffTicket.fromJson(Map<String, dynamic> json) =>
      _$LoginHandoffTicketFromJson(json);

  final String code;
  final int expiresInSeconds;

  Map<String, dynamic> toJson() => _$LoginHandoffTicketToJson(this);
}

@JsonSerializable()
class LoginHandoffSession {
  const LoginHandoffSession({
    required this.accessToken,
    this.workshopId,
    this.workshopCode,
  });

  factory LoginHandoffSession.fromJson(Map<String, dynamic> json) =>
      _$LoginHandoffSessionFromJson(json);

  final String accessToken;
  final String? workshopId;
  final String? workshopCode;

  Map<String, dynamic> toJson() => _$LoginHandoffSessionToJson(this);
}
