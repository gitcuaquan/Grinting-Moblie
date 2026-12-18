// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ops_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpsLogEntryFrom _$OpsLogEntryFromFromJson(Map<String, dynamic> json) =>
    OpsLogEntryFrom(
      ip: json['ip'] as String?,
      headers: Map<String, String>.from(json['headers'] as Map),
    );

Map<String, dynamic> _$OpsLogEntryFromToJson(OpsLogEntryFrom instance) =>
    <String, dynamic>{'ip': ?instance.ip, 'headers': instance.headers};

OpsLogEntry _$OpsLogEntryFromJson(Map<String, dynamic> json) => OpsLogEntry(
  id: json['id'] as String,
  type: $enumDecode(
    _$OpsLogEntryTypeEnumMap,
    json['type'],
    unknownValue: OpsLogEntryType.unknown,
  ),
  at: json['at'] as String,
  finished: json['finished'] as bool,
  hasError: json['hasError'] as bool,
  requestId: json['requestId'] as String?,
  pid: (json['pid'] as num?)?.toInt(),
  seq: (json['seq'] as num?)?.toInt(),
  method: json['method'] as String?,
  path: json['path'] as String?,
  status: (json['status'] as num?)?.toInt(),
  ms: (json['ms'] as num?)?.toDouble(),
  aborted: json['aborted'] as bool?,
  route: json['route'] as String?,
  code: json['code'] as String?,
  service: json['service'] as String?,
  event: json['event'] as String?,
  origin: json['origin'] as String?,
  query: json['query'],
  from: json['from'] == null
      ? null
      : OpsLogEntryFrom.fromJson(json['from'] as Map<String, dynamic>),
  reqBody: json['reqBody'],
  resBody: json['resBody'],
  handlerFile: json['handlerFile'] as String?,
  user: json['user'] as String?,
  workshop: json['workshop'] as String?,
  error: json['error'] as String?,
);

Map<String, dynamic> _$OpsLogEntryToJson(OpsLogEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$OpsLogEntryTypeEnumMap[instance.type]!,
      'at': instance.at,
      'finished': instance.finished,
      'hasError': instance.hasError,
      'requestId': ?instance.requestId,
      'pid': ?instance.pid,
      'seq': ?instance.seq,
      'method': ?instance.method,
      'path': ?instance.path,
      'status': ?instance.status,
      'ms': ?instance.ms,
      'aborted': ?instance.aborted,
      'route': ?instance.route,
      'code': ?instance.code,
      'service': ?instance.service,
      'event': ?instance.event,
      'origin': ?instance.origin,
      'query': ?instance.query,
      'from': ?instance.from?.toJson(),
      'reqBody': ?instance.reqBody,
      'resBody': ?instance.resBody,
      'handlerFile': ?instance.handlerFile,
      'user': ?instance.user,
      'workshop': ?instance.workshop,
      'error': ?instance.error,
    };

const _$OpsLogEntryTypeEnumMap = {
  OpsLogEntryType.request: 'request',
  OpsLogEntryType.external: 'external',
  OpsLogEntryType.lifecycle: 'lifecycle',
  OpsLogEntryType.crash: 'crash',
  OpsLogEntryType.unknown: '__unknown__',
};

OpsLogDay _$OpsLogDayFromJson(Map<String, dynamic> json) => OpsLogDay(
  date: json['date'] as String,
  count: (json['count'] as num).toInt(),
);

Map<String, dynamic> _$OpsLogDayToJson(OpsLogDay instance) => <String, dynamic>{
  'date': instance.date,
  'count': instance.count,
};

OpsLogPage _$OpsLogPageFromJson(Map<String, dynamic> json) => OpsLogPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => OpsLogEntry.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextBefore: json['nextBefore'] as String?,
);

Map<String, dynamic> _$OpsLogPageToJson(OpsLogPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextBefore': ?instance.nextBefore,
    };

Map<String, dynamic> _$OpsLogSearchParamsToJson(OpsLogSearchParams instance) =>
    <String, dynamic>{
      'date': instance.date,
      'before': ?instance.before,
      'limit': ?instance.limit,
      'keyword': ?instance.keyword,
      'level': ?_$OpsLogLevelEnumMap[instance.level],
      'type': ?_$OpsLogEntryTypeEnumMap[instance.type],
      'incomplete': ?instance.incomplete,
    };

const _$OpsLogLevelEnumMap = {
  OpsLogLevel.error: 'error',
  OpsLogLevel.server: 'server',
};
