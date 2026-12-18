// Port từ shared/types/labor-rate.ts.
//
// Đơn giá quy giờ ra tiền, dùng để tính **giá vốn thực tế**.
//
// Hai loại gắn vào hai đối tượng khác nhau: **giờ máy** gắn theo công nghệ (máy thuộc về
// công nghệ), còn **giờ công** gắn theo **tài khoản nhân viên** — hai người cùng đứng máy thêu
// không dùng chung một đơn giá.
//
// Đơn giá lưu theo phiên bản: đặt giá mới thì bản đang chạy tự đóng lại, `effectiveTo` `null`
// là bản đang hiệu lực. Không sửa đè bản cũ vì giá vốn đã chốt phải tra được.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'labor_rate.g.dart';

/// Bộ lọc danh sách giờ công: tất cả / đã khai giá / chưa khai giá.
@JsonEnum(alwaysCreate: true)
enum UserLaborRateParamsStatus { all, rated, missing }

/// Loại đối tượng của lịch sử đơn giá.
@JsonEnum(alwaysCreate: true)
enum LaborRateHistoryKind { machine, user }

/// `technologyId` null là đơn giá **mặc định** của xưởng, dùng khi công nghệ chưa khai riêng.
@JsonSerializable()
class MachineRate {
  const MachineRate({
    required this.id,
    this.technologyId,
    this.technologyCode,
    this.technologyName,
    required this.unitPrice,
    required this.effectiveFrom,
    this.effectiveTo,
  });

  factory MachineRate.fromJson(Map<String, dynamic> json) =>
      _$MachineRateFromJson(json);

  final String id;
  final String? technologyId;
  final String? technologyCode;
  final String? technologyName;

  /// Tiền mỗi giờ máy.
  final Money unitPrice;
  final String effectiveFrom;
  final String? effectiveTo;

  Map<String, dynamic> toJson() => _$MachineRateToJson(this);
}

@JsonSerializable()
class UserLaborRate {
  const UserLaborRate({
    required this.id,
    required this.userId,
    required this.userFullName,
    required this.userEmail,
    required this.unitPrice,
    required this.effectiveFrom,
    this.effectiveTo,
  });

  factory UserLaborRate.fromJson(Map<String, dynamic> json) =>
      _$UserLaborRateFromJson(json);

  final String id;
  final String userId;
  final String userFullName;
  final String userEmail;

  /// Tiền mỗi giờ công.
  final Money unitPrice;
  final String effectiveFrom;
  final String? effectiveTo;

  Map<String, dynamic> toJson() => _$UserLaborRateToJson(this);
}

/// Dòng hiện tại của danh sách nhân công, gồm cả người chưa từng khai giá.
@JsonSerializable()
class UserLaborRateSummary {
  const UserLaborRateSummary({
    required this.userId,
    required this.userFullName,
    required this.userEmail,
    this.unitPrice,
    this.effectiveFrom,
    this.effectiveTo,
    required this.hasProductionGap,
  });

  factory UserLaborRateSummary.fromJson(Map<String, dynamic> json) =>
      _$UserLaborRateSummaryFromJson(json);

  final String userId;
  final String userFullName;
  final String userEmail;
  final Money? unitPrice;
  final String? effectiveFrom;
  final String? effectiveTo;
  final bool hasProductionGap;

  Map<String, dynamic> toJson() => _$UserLaborRateSummaryToJson(this);
}

/// Một người đã có giờ làm nhưng chưa quy được ra tiền — giờ của họ đang rơi khỏi giá vốn
/// thực, nên đây là hàng đợi việc chứ không phải báo cáo.
@JsonSerializable()
class LaborRateGap {
  const LaborRateGap({
    required this.userId,
    required this.userFullName,
    required this.userEmail,
    required this.stepCount,
    required this.allocatedHours,
    required this.firstStepAt,
    required this.lastStepAt,
  });

  factory LaborRateGap.fromJson(Map<String, dynamic> json) =>
      _$LaborRateGapFromJson(json);

  final String userId;
  final String userFullName;
  final String userEmail;
  final int stepCount;

  /// Số giờ, có thể lẻ.
  final double allocatedHours;
  final String firstStepAt;
  final String lastStepAt;

  Map<String, dynamic> toJson() => _$LaborRateGapToJson(this);
}

@JsonSerializable(createFactory: false)
class MachineRateParams {
  const MachineRateParams({
    this.technologyId,
    this.includeHistory,
    this.asOf,
    this.defaultOnly,
  });

  final String? technologyId;
  final bool? includeHistory;

  /// Instant ISO 8601.
  final String? asOf;
  final bool? defaultOnly;

  Map<String, dynamic> toJson() => _$MachineRateParamsToJson(this);
}

@JsonSerializable(createFactory: false)
class UserLaborRateParams {
  const UserLaborRateParams({
    this.userId,
    this.keyword,
    this.status,
    this.page,
    this.pageSize,
  });

  final String? userId;
  final String? keyword;
  final UserLaborRateParamsStatus? status;
  final int? page;
  final int? pageSize;

  Map<String, dynamic> toJson() => _$UserLaborRateParamsToJson(this);
}

@JsonSerializable(createFactory: false)
class LaborRateGapParams {
  const LaborRateGapParams({this.limit});

  final int? limit;

  Map<String, dynamic> toJson() => _$LaborRateGapParamsToJson(this);
}

@JsonSerializable()
class LaborRateGapPage {
  const LaborRateGapPage({
    required this.items,
    required this.totalCount,
    required this.hasMore,
  });

  factory LaborRateGapPage.fromJson(Map<String, dynamic> json) =>
      _$LaborRateGapPageFromJson(json);

  final List<LaborRateGap> items;
  final int totalCount;
  final bool hasMore;

  Map<String, dynamic> toJson() => _$LaborRateGapPageToJson(this);
}

@JsonSerializable(createFactory: false)
class LaborRateHistoryParams {
  const LaborRateHistoryParams({
    required this.kind,
    this.technologyId,
    this.userId,
    this.defaultOnly,
  });

  final LaborRateHistoryKind kind;
  final String? technologyId;
  final String? userId;
  final bool? defaultOnly;

  Map<String, dynamic> toJson() => _$LaborRateHistoryParamsToJson(this);
}
