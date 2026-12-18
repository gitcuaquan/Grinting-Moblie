// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuditActor _$AuditActorFromJson(Map<String, dynamic> json) => AuditActor(
  id: json['id'] as String,
  fullName: json['fullName'] as String?,
  email: json['email'] as String?,
  userType: json['userType'] as String?,
  isDeleted: json['isDeleted'] as bool,
);

Map<String, dynamic> _$AuditActorToJson(AuditActor instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': ?instance.fullName,
      'email': ?instance.email,
      'userType': ?instance.userType,
      'isDeleted': instance.isDeleted,
    };

AuditLog _$AuditLogFromJson(Map<String, dynamic> json) => AuditLog(
  id: json['id'] as String,
  workshopId: json['workshopId'] as String?,
  actorId: json['actorId'] as String?,
  actor: json['actor'] == null
      ? null
      : AuditActor.fromJson(json['actor'] as Map<String, dynamic>),
  action: json['action'] as String,
  entityType: json['entityType'] as String,
  entityId: json['entityId'] as String?,
  entityLabel: json['entityLabel'] as String?,
  summary: json['summary'] as String,
  detail: json['detail'],
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$AuditLogToJson(AuditLog instance) => <String, dynamic>{
  'id': instance.id,
  'workshopId': ?instance.workshopId,
  'actorId': ?instance.actorId,
  'actor': ?instance.actor?.toJson(),
  'action': instance.action,
  'entityType': instance.entityType,
  'entityId': ?instance.entityId,
  'entityLabel': ?instance.entityLabel,
  'summary': instance.summary,
  'detail': ?instance.detail,
  'createdAt': instance.createdAt,
};

LoginAudit _$LoginAuditFromJson(Map<String, dynamic> json) => LoginAudit(
  id: json['id'] as String,
  email: json['email'] as String?,
  userId: json['userId'] as String?,
  event: json['event'] as String,
  isSuccess: json['isSuccess'] as bool,
  reason: json['reason'] as String?,
  ipAddress: json['ipAddress'] as String?,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$LoginAuditToJson(LoginAudit instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': ?instance.email,
      'userId': ?instance.userId,
      'event': instance.event,
      'isSuccess': instance.isSuccess,
      'reason': ?instance.reason,
      'ipAddress': ?instance.ipAddress,
      'createdAt': instance.createdAt,
    };

Map<String, dynamic> _$AuditLogSearchParamsToJson(
  AuditLogSearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'actorId': ?instance.actorId,
  'entityType': ?instance.entityType,
  'entityId': ?instance.entityId,
  'action': ?instance.action,
  'orderBy': ?instance.orderBy,
};

Map<String, dynamic> _$LoginAuditParamsToJson(LoginAuditParams instance) =>
    <String, dynamic>{
      'fromDate': ?instance.fromDate,
      'toDate': ?instance.toDate,
      'page': ?instance.page,
      'pageSize': ?instance.pageSize,
      'email': ?instance.email,
      'userId': ?instance.userId,
      'keyword': ?instance.keyword,
      'isSuccess': ?instance.isSuccess,
      'orderBy': ?instance.orderBy,
    };

WebhookLog _$WebhookLogFromJson(Map<String, dynamic> json) => WebhookLog(
  id: json['id'] as String,
  source: $enumDecode(
    _$WebhookLogSourceEnumMap,
    json['source'],
    unknownValue: WebhookLogSource.unknown,
  ),
  jobId: json['jobId'] as String?,
  jobStatus: json['jobStatus'] as String?,
  payload: json['payload'],
  receivedAt: json['receivedAt'] as String,
);

Map<String, dynamic> _$WebhookLogToJson(WebhookLog instance) =>
    <String, dynamic>{
      'id': instance.id,
      'source': _$WebhookLogSourceEnumMap[instance.source]!,
      'jobId': ?instance.jobId,
      'jobStatus': ?instance.jobStatus,
      'payload': ?instance.payload,
      'receivedAt': instance.receivedAt,
    };

const _$WebhookLogSourceEnumMap = {
  WebhookLogSource.lenfulLabel: 'lenful_label',
  WebhookLogSource.unknown: '__unknown__',
};

Map<String, dynamic> _$WebhookLogParamsToJson(WebhookLogParams instance) =>
    <String, dynamic>{
      'fromDate': ?instance.fromDate,
      'toDate': ?instance.toDate,
      'page': ?instance.page,
      'pageSize': ?instance.pageSize,
      'keyword': ?instance.keyword,
    };

const _$AuditLogOrderByEnumMap = {
  AuditLogOrderBy.action: 'action',
  AuditLogOrderBy.entityType: 'entityType',
  AuditLogOrderBy.actorId: 'actorId',
  AuditLogOrderBy.workshopId: 'workshopId',
  AuditLogOrderBy.createdAt: 'createdAt',
};
