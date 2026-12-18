// Port từ shared/types/audit.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'audit.g.dart';

/// Người thực hiện một dòng nhật ký, enrich từ bảng `users` ngay ở tầng đọc.
/// `null` = việc hệ thống (không có actor). [isDeleted] = tài khoản đã xoá mềm nhưng bản ghi
/// vẫn còn.
@JsonSerializable()
class AuditActor {
  const AuditActor({
    required this.id,
    this.fullName,
    this.email,
    this.userType,
    required this.isDeleted,
  });

  factory AuditActor.fromJson(Map<String, dynamic> json) =>
      _$AuditActorFromJson(json);

  final String id;
  final String? fullName;
  final String? email;
  final String? userType;
  final bool isDeleted;

  Map<String, dynamic> toJson() => _$AuditActorToJson(this);
}

/// Một dòng nhật ký nghiệp vụ: ai ([actor]) làm gì ([action]) lên bản ghi nào
/// ([entityType] + [entityId]). [summary] là câu mô tả BE dựng sẵn để hiển thị thẳng.
@JsonSerializable()
class AuditLog {
  const AuditLog({
    required this.id,
    this.workshopId,
    this.actorId,
    this.actor,
    required this.action,
    required this.entityType,
    this.entityId,
    this.entityLabel,
    required this.summary,
    this.detail,
    required this.createdAt,
  });

  factory AuditLog.fromJson(Map<String, dynamic> json) =>
      _$AuditLogFromJson(json);

  final String id;

  /// `null` = việc hệ thống, không thuộc xưởng nào.
  final String? workshopId;

  /// Raw id cho phần kỹ thuật; [actor] mới là thứ để hiển thị.
  final String? actorId;
  final AuditActor? actor;

  /// Mã hành động dạng `product.update`.
  final String action;
  final String entityType;
  final String? entityId;

  /// Nhãn nghiệp vụ của đối tượng (SKU, tên…) nếu resolve được; `null` = chỉ có id.
  final String? entityLabel;
  final String summary;

  /// Payload thô đã được parse sẵn thành object/array/primitive.
  final Object? detail;
  final String createdAt;

  Map<String, dynamic> toJson() => _$AuditLogToJson(this);
}

/// Một lần đăng nhập: bằng mật khẩu hoặc quét thẻ. [event] là mã do BE đặt, [isSuccess] mới
/// là thứ quyết định thành công hay không.
@JsonSerializable()
class LoginAudit {
  const LoginAudit({
    required this.id,
    this.email,
    this.userId,
    required this.event,
    required this.isSuccess,
    this.reason,
    this.ipAddress,
    required this.createdAt,
  });

  factory LoginAudit.fromJson(Map<String, dynamic> json) =>
      _$LoginAuditFromJson(json);

  final String id;

  /// `null` khi quét thẻ không khớp tài khoản nào.
  final String? email;
  final String? userId;
  final String event;
  final bool isSuccess;

  /// Lý do thất bại, chỉ có khi [isSuccess] là `false`.
  final String? reason;
  final String? ipAddress;
  final String createdAt;

  Map<String, dynamic> toJson() => _$LoginAuditToJson(this);
}

/// Cột sắp xếp của `/audit-logs`. Dùng [AuditLogSearchParams.orderBy] dạng
/// `field`, `field:asc` hoặc `field:desc`.
@JsonEnum(alwaysCreate: true)
enum AuditLogOrderBy { action, entityType, actorId, workshopId, createdAt }

/// Bộ lọc của `/audit-logs`. Tài khoản không phải Admin bị BE ép về xưởng đang làm việc,
/// nên không có tham số chọn xưởng. Khoảng ngày dùng `fromDate`/`toDate` (ISO instant).
@JsonSerializable(createFactory: false)
class AuditLogSearchParams extends PaginationParams {
  const AuditLogSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.actorId,
    this.entityType,
    this.entityId,
    this.action,
    this.orderBy,
  });

  final String? actorId;
  final String? entityType;
  final String? entityId;

  /// Mã hành động dạng `user.permission_change`.
  final String? action;

  /// `SortExpression<AuditLogOrderBy>`: tên cột trong [AuditLogOrderBy], có thể kèm
  /// `:asc` / `:desc`, VD `createdAt:desc`.
  final String? orderBy;

  @override
  Map<String, dynamic> toJson() => _$AuditLogSearchParamsToJson(this);
}

/// Nhật ký đăng nhập — lọc **ở server**: [keyword] quét email/IP/sự kiện/lý do, [isSuccess]
/// lọc theo kết quả. Nhờ vậy `totalCount` phản ánh đúng bộ lọc đang xem.
@JsonSerializable(createFactory: false)
class LoginAuditParams extends PaginationParams {
  const LoginAuditParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.email,
    this.userId,
    this.keyword,
    this.isSuccess,
    this.orderBy,
  });

  final String? email;
  final String? userId;
  final String? keyword;
  final bool? isSuccess;
  final String? orderBy;

  @override
  Map<String, dynamic> toJson() => _$LoginAuditParamsToJson(this);
}

/// Nguồn gọi webhook. Hiện chỉ có Lenful Label Services.
@JsonEnum(alwaysCreate: true)
enum WebhookLogSource {
  @JsonValue('lenful_label')
  lenfulLabel,
  @JsonValue('__unknown__')
  unknown,
}

/// Một lần dịch vụ ngoài gọi webhook về — lưu nguyên payload.
@JsonSerializable()
class WebhookLog {
  const WebhookLog({
    required this.id,
    required this.source,
    this.jobId,
    this.jobStatus,
    this.payload,
    required this.receivedAt,
  });

  factory WebhookLog.fromJson(Map<String, dynamic> json) =>
      _$WebhookLogFromJson(json);

  final String id;
  @JsonKey(unknownEnumValue: WebhookLogSource.unknown)
  final WebhookLogSource source;
  final String? jobId;
  final String? jobStatus;
  final Object? payload;
  final String receivedAt;

  Map<String, dynamic> toJson() => _$WebhookLogToJson(this);
}

/// [keyword] quét mã job, trạng thái và nội dung payload.
@JsonSerializable(createFactory: false)
class WebhookLogParams extends PaginationParams {
  const WebhookLogParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.keyword,
  });

  final String? keyword;

  @override
  Map<String, dynamic> toJson() => _$WebhookLogParamsToJson(this);
}
