// Port từ shared/types/opsLog.ts.

import 'package:json_annotation/json_annotation.dart';

part 'ops_log.g.dart';

/// Loại dòng log vận hành.
@JsonEnum(alwaysCreate: true)
enum OpsLogEntryType {
  request,
  external,
  lifecycle,
  crash,
  @JsonValue('__unknown__')
  unknown,
}

/// Lọc theo mức log.
@JsonEnum(alwaysCreate: true)
enum OpsLogLevel { error, server }

/// Nguồn của request (chỉ có ở bản đầy đủ).
@JsonSerializable()
class OpsLogEntryFrom {
  const OpsLogEntryFrom({this.ip, required this.headers});

  factory OpsLogEntryFrom.fromJson(Map<String, dynamic> json) =>
      _$OpsLogEntryFromFromJson(json);

  final String? ip;
  final Map<String, String> headers;

  Map<String, dynamic> toJson() => _$OpsLogEntryFromToJson(this);
}

/// Một dòng log vận hành. Danh sách trả bản rút gọn (không body); đủ nội dung lấy theo [id].
@JsonSerializable()
class OpsLogEntry {
  const OpsLogEntry({
    required this.id,
    required this.type,
    required this.at,
    required this.finished,
    required this.hasError,
    this.requestId,
    this.pid,
    this.seq,
    this.method,
    this.path,
    this.status,
    this.ms,
    this.aborted,
    this.route,
    this.code,
    this.service,
    this.event,
    this.origin,
    this.query,
    this.from,
    this.reqBody,
    this.resBody,
    this.handlerFile,
    this.user,
    this.workshop,
    this.error,
  });

  factory OpsLogEntry.fromJson(Map<String, dynamic> json) =>
      _$OpsLogEntryFromJson(json);

  final String id;
  @JsonKey(unknownEnumValue: OpsLogEntryType.unknown)
  final OpsLogEntryType type;
  final String at;

  /// `false` ở dòng `request` nghĩa là chưa kết thúc: app sập, tiến trình bị dừng hoặc đang treo.
  final bool finished;
  final bool hasError;
  final String? requestId;
  final int? pid;
  final int? seq;
  final String? method;
  final String? path;
  final int? status;

  /// Thời gian xử lý (ms).
  final double? ms;
  final bool? aborted;
  final String? route;
  final String? code;
  final String? service;
  final String? event;
  final String? origin;

  // Các trường dưới chỉ có ở bản đầy đủ.
  final Object? query;
  final OpsLogEntryFrom? from;
  final Object? reqBody;
  final Object? resBody;
  final String? handlerFile;
  final String? user;
  final String? workshop;
  final String? error;

  Map<String, dynamic> toJson() => _$OpsLogEntryToJson(this);
}

@JsonSerializable()
class OpsLogDay {
  const OpsLogDay({required this.date, required this.count});

  factory OpsLogDay.fromJson(Map<String, dynamic> json) =>
      _$OpsLogDayFromJson(json);

  final String date;
  final int count;

  Map<String, dynamic> toJson() => _$OpsLogDayToJson(this);
}

@JsonSerializable()
class OpsLogPage {
  const OpsLogPage({required this.items, this.nextBefore});

  factory OpsLogPage.fromJson(Map<String, dynamic> json) =>
      _$OpsLogPageFromJson(json);

  final List<OpsLogEntry> items;

  /// Truyền vào `before` để tải phần tiếp theo; `null` là đã hết.
  final String? nextBefore;

  Map<String, dynamic> toJson() => _$OpsLogPageToJson(this);
}

@JsonSerializable(createFactory: false)
class OpsLogSearchParams {
  const OpsLogSearchParams({
    required this.date,
    this.before,
    this.limit,
    this.keyword,
    this.level,
    this.type,
    this.incomplete,
  });

  final String date;
  final String? before;
  final int? limit;
  final String? keyword;
  final OpsLogLevel? level;
  final OpsLogEntryType? type;
  final bool? incomplete;

  Map<String, dynamic> toJson() => _$OpsLogSearchParamsToJson(this);
}
