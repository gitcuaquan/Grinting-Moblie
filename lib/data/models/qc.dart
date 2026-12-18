// Port từ shared/types/qc.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'qc.g.dart';

@JsonEnum(alwaysCreate: true)
enum QcResult {
  pass,
  fail,
  @JsonValue('__unknown__')
  unknown,
}

/// `product` là ảnh thành phẩm, `defect` là ảnh lỗi. Bỏ trống thì BE suy theo kết luận.
@JsonEnum(alwaysCreate: true)
enum QcPhotoKind {
  product,
  defect,
  @JsonValue('__unknown__')
  unknown,
}

/// Nhóm nguyên nhân lỗi QC. Dùng để PHÂN LOẠI nguyên nhân phục vụ truy vết và thống kê chất
/// lượng; KHÔNG tự sinh chế tài tài chính hay kết luận trách nhiệm cá nhân.
@JsonEnum(alwaysCreate: true)
enum QcFailureCategory {
  @JsonValue('production_fault')
  productionFault,
  @JsonValue('machine_fault')
  machineFault,
  @JsonValue('design_fault')
  designFault,
  @JsonValue('material_fault')
  materialFault,
  @JsonValue('__unknown__')
  unknown,
}

/// Nơi được chọn một lỗi trong Bộ lỗi: QC không đạt · thợ báo trên chuyền.
@JsonEnum(alwaysCreate: true)
enum FailureReasonUsage {
  qc,
  line,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum QcQueueOrderBy { unitCode, orderCode, productName, updatedAt }

@JsonSerializable()
class QcQueueMockup {
  const QcQueueMockup({
    required this.printPosition,
    required this.thumbUrl,
    required this.url,
  });

  factory QcQueueMockup.fromJson(Map<String, dynamic> json) =>
      _$QcQueueMockupFromJson(json);

  final String printPosition;
  final String thumbUrl;
  final String url;

  Map<String, dynamic> toJson() => _$QcQueueMockupToJson(this);
}

/// Một ô bước × vị trí đã chạy xong — để người kiểm biết ai làm, máy nào, lúc nào.
@JsonSerializable()
class QcQueueRun {
  const QcQueueRun({
    required this.stepName,
    required this.printPosition,
    this.operatorName,
    this.machineCode,
    this.startedAt,
    this.endedAt,
  });

  factory QcQueueRun.fromJson(Map<String, dynamic> json) =>
      _$QcQueueRunFromJson(json);

  final String stepName;
  final String printPosition;
  final String? operatorName;
  final String? machineCode;
  final String? startedAt;
  final String? endedAt;

  Map<String, dynamic> toJson() => _$QcQueueRunToJson(this);
}

/// Chỉ chiếc đã chạy hết bộ bước mới vào hàng đợi QC.
@JsonSerializable()
class QcQueueRow {
  const QcQueueRow({
    required this.unitId,
    required this.unitCode,
    this.qrPayload,
    required this.reworkSeq,
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.orderItemId,
    required this.productSku,
    required this.productName,
    required this.variantSku,
    this.mockupUrl,
    required this.mockups,
    required this.technologyId,
    required this.technologyCode,
    required this.technologyName,
    required this.waitingSince,
    required this.runs,
    this.lastFailure,
  });

  factory QcQueueRow.fromJson(Map<String, dynamic> json) =>
      _$QcQueueRowFromJson(json);

  final String unitId;
  final String unitCode;
  final String? qrPayload;

  /// 0 là hàng làm lần đầu.
  final int reworkSeq;
  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final String orderItemId;
  final String productSku;
  final String productName;
  final String variantSku;

  /// Mang sẵn để đặt cạnh ảnh thành phẩm mà đối chiếu, khỏi gọi thêm.
  final String? mockupUrl;

  /// Mockup từng vị trí in, xếp theo thứ tự vùng của dòng đơn.
  final List<QcQueueMockup> mockups;

  /// Công nghệ của order item — nguồn để lọc nguyên nhân lỗi QC theo công nghệ ở màn kiểm.
  final String technologyId;
  final String technologyCode;
  final String technologyName;
  final String waitingSince;
  final List<QcQueueRun> runs;

  /// Lần kiểm không đạt sinh ra chiếc làm lại này. Null với hàng làm lần đầu.
  final QcQueueLastFailure? lastFailure;

  Map<String, dynamic> toJson() => _$QcQueueRowToJson(this);
}

@JsonSerializable()
class QcQueueLastFailure {
  const QcQueueLastFailure({
    this.inspectorName,
    required this.inspectedAt,
    this.reasonLabel,
  });

  factory QcQueueLastFailure.fromJson(Map<String, dynamic> json) =>
      _$QcQueueLastFailureFromJson(json);

  final String? inspectorName;
  final String inspectedAt;
  final String? reasonLabel;

  Map<String, dynamic> toJson() => _$QcQueueLastFailureToJson(this);
}

@JsonSerializable(createFactory: false)
class QcQueueParams extends PaginationParams {
  const QcQueueParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.orderBy,
    this.unitCode,
  });

  /// `SortExpression<QcQueueOrderBy>`: tên cột của [QcQueueOrderBy], có thể kèm `:asc` / `:desc`.
  final String? orderBy;
  final String? unitCode;

  @override
  Map<String, dynamic> toJson() => _$QcQueueParamsToJson(this);
}

@JsonSerializable()
class QcPhoto {
  const QcPhoto({
    required this.id,
    required this.s3Key,
    required this.url,
    required this.kind,
    required this.createdAt,
  });

  factory QcPhoto.fromJson(Map<String, dynamic> json) =>
      _$QcPhotoFromJson(json);

  final String id;
  final String s3Key;

  /// URL công khai của ảnh (CDN nếu có) — bày thẳng được, không phải tự ghép từ key.
  final String url;
  @JsonKey(unknownEnumValue: QcPhotoKind.unknown)
  final QcPhotoKind kind;
  final String createdAt;

  Map<String, dynamic> toJson() => _$QcPhotoToJson(this);
}

/// `note` là dữ liệu nội bộ, không hiện cho seller.
///
/// `failureReasonCode/Label/Category` là SNAPSHOT chụp tại thời điểm QC không đạt, KHÔNG đọc
/// động từ danh mục lý do lỗi — lịch sử QC cũ giữ nguyên dù admin sửa lý do sau này.
/// `failureReasonId` chỉ để truy vết nguồn.
@JsonSerializable()
class QcInspection {
  const QcInspection({
    required this.id,
    required this.unitId,
    required this.unitCode,
    required this.inspectorUserId,
    this.inspectorName,
    required this.result,
    this.failureReasonId,
    this.failureReasonCode,
    this.failureReasonLabel,
    this.failureCategory,
    this.note,
    required this.inspectedAt,
    required this.photos,
  });

  factory QcInspection.fromJson(Map<String, dynamic> json) =>
      _$QcInspectionFromJson(json);

  final String id;
  final String unitId;
  final String unitCode;
  final String inspectorUserId;
  final String? inspectorName;
  @JsonKey(unknownEnumValue: QcResult.unknown)
  final QcResult result;
  final String? failureReasonId;
  final String? failureReasonCode;
  final String? failureReasonLabel;
  @JsonKey(unknownEnumValue: QcFailureCategory.unknown)
  final QcFailureCategory? failureCategory;
  final String? note;
  final String inspectedAt;
  final List<QcPhoto> photos;

  Map<String, dynamic> toJson() => _$QcInspectionToJson(this);
}

@JsonSerializable(createFactory: false)
class QcPhotoInput {
  const QcPhotoInput({required this.s3Key, this.kind});

  final String s3Key;
  final QcPhotoKind? kind;

  Map<String, dynamic> toJson() => _$QcPhotoInputToJson(this);
}

/// Ảnh bắt buộc kể cả khi đạt — bằng chứng bảo vệ xưởng khi khách khiếu nại.
@JsonSerializable(createFactory: false)
class QcPassInput {
  const QcPassInput({required this.unitId, required this.photos, this.note});

  final String unitId;
  final List<QcPhotoInput> photos;
  final String? note;

  Map<String, dynamic> toJson() => _$QcPassInputToJson(this);
}

/// Ít nhất một ảnh lỗi bắt buộc. `failureReasonId` và `note` TÙY CHỌN — null = "chưa xác định
/// nguyên nhân", có thể gán sau qua `assignInspectionCause`.
@JsonSerializable(createFactory: false)
class QcFailInput {
  const QcFailInput({
    required this.unitId,
    this.failureReasonId,
    this.note,
    this.printPosition,
    required this.photos,
  });

  final String unitId;
  final String? failureReasonId;
  final String? note;

  /// Vùng lỗi — người làm vùng đó chịu. Bỏ trống: chiếc một vùng BE tự lấy, nhiều vùng thì
  /// quản lý gán khi xác nhận.
  final String? printPosition;
  final List<QcPhotoInput> photos;

  Map<String, dynamic> toJson() => _$QcFailInputToJson(this);
}

/// Chiếc hỏng chuyển `scrapped` nhưng giữ nguyên tiến trình để truy thu, đồng thời sinh một
/// chiếc làm lại ở trạng thái chờ xuất phôi. `nextStep` là câu nhắc BE viết sẵn: chiếc làm lại
/// bắt buộc quay về bước xuất phôi, và lần xuất đó phải nhập lý do.
@JsonSerializable()
class QcFailResult {
  const QcFailResult({
    required this.reworkUnitId,
    required this.reworkUnitCode,
    required this.nextStep,
  });

  factory QcFailResult.fromJson(Map<String, dynamic> json) =>
      _$QcFailResultFromJson(json);

  final String reworkUnitId;
  final String reworkUnitCode;
  final String nextStep;

  Map<String, dynamic> toJson() => _$QcFailResultToJson(this);
}

/// `scrappedUnits` không tính vào `totalUnits` nhưng vẫn đếm riêng.
@JsonSerializable()
class QcOrderProgress {
  const QcOrderProgress({
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.status,
    required this.totalUnits,
    required this.passedUnits,
    required this.waitingQcUnits,
    required this.reworkUnits,
    required this.scrappedUnits,
    required this.isReadyToPack,
    required this.orderCreatedAt,
  });

  factory QcOrderProgress.fromJson(Map<String, dynamic> json) =>
      _$QcOrderProgressFromJson(json);

  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final String status;
  final int totalUnits;
  final int passedUnits;
  final int waitingQcUnits;
  final int reworkUnits;
  final int scrappedUnits;
  final bool isReadyToPack;
  final String orderCreatedAt;

  Map<String, dynamic> toJson() => _$QcOrderProgressToJson(this);
}

@JsonSerializable(createFactory: false)
class QcOrderProgressParams extends PaginationParams {
  const QcOrderProgressParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.readyOnly,
  });

  /// `true` = chỉ đơn đã đủ chiếc.
  final bool? readyOnly;

  @override
  Map<String, dynamic> toJson() => _$QcOrderProgressParamsToJson(this);
}

/// Công nghệ được gán cho một nguyên nhân lỗi (projection nhẹ của `Technology`).
@JsonSerializable()
class QcFailureReasonTechnology {
  const QcFailureReasonTechnology({
    required this.id,
    required this.code,
    required this.name,
  });

  factory QcFailureReasonTechnology.fromJson(Map<String, dynamic> json) =>
      _$QcFailureReasonTechnologyFromJson(json);

  final String id;
  final String code;
  final String name;

  Map<String, dynamic> toJson() => _$QcFailureReasonTechnologyToJson(this);
}

/// Mục dùng chung của hệ thống có `workshopId = null` và `isShared = true`, xưởng không sửa
/// được; mục riêng của xưởng xếp trước. Người kiểm chỉ chọn được mục `isActive = true`.
///
/// `technologyIds` rỗng ⇒ áp dụng cho MỌI công nghệ; có phần tử ⇒ chỉ các công nghệ đó.
@JsonSerializable()
class QcFailureReason {
  const QcFailureReason({
    required this.id,
    this.workshopId,
    required this.isShared,
    required this.code,
    required this.label,
    required this.category,
    required this.usages,
    this.description,
    required this.isActive,
    required this.technologyIds,
    required this.technologies,
    required this.usageCount,
    this.createdAt,
    this.updatedAt,
  });

  factory QcFailureReason.fromJson(Map<String, dynamic> json) =>
      _$QcFailureReasonFromJson(json);

  final String id;
  final String? workshopId;
  final bool isShared;
  final String code;
  final String label;
  @JsonKey(unknownEnumValue: QcFailureCategory.unknown)
  final QcFailureCategory category;
  @JsonKey(unknownEnumValue: FailureReasonUsage.unknown)
  final List<FailureReasonUsage> usages;

  /// Hướng dẫn "khi nào nên chọn" cho QC; null nếu chưa mô tả.
  final String? description;
  final bool isActive;

  /// Rỗng = mọi công nghệ. Kèm `technologies` để hiển thị mà không phải tra thêm.
  final List<String> technologyIds;
  final List<QcFailureReasonTechnology> technologies;

  /// Số lần lỗi (QC + sổ lỗi, trong xưởng hiện tại) đang tham chiếu — cơ sở chặn xoá và hiện
  /// "đang dùng".
  final int usageCount;
  final String? createdAt;
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$QcFailureReasonToJson(this);
}

@JsonSerializable(createFactory: false)
class QcFailureReasonParams {
  const QcFailureReasonParams({
    this.category,
    this.usage,
    this.isActive,
    this.technologyId,
    this.orderBy,
  });

  final QcFailureCategory? category;
  final FailureReasonUsage? usage;
  final bool? isActive;

  /// Lọc theo công nghệ: trả nguyên nhân "mọi công nghệ" + nguyên nhân có map đúng công nghệ này.
  final String? technologyId;
  final String? orderBy;

  Map<String, dynamic> toJson() => _$QcFailureReasonParamsToJson(this);
}

@JsonSerializable(createFactory: false)
class CreateQcFailureReasonInput {
  const CreateQcFailureReasonInput({
    required this.code,
    required this.label,
    required this.category,
    required this.usages,
    this.description,
    required this.technologyIds,
    this.isActive,
  });

  /// ≤64, viết hoa, duy nhất trong xưởng.
  final String code;
  final String label;
  final QcFailureCategory category;
  final List<FailureReasonUsage> usages;
  final String? description;

  /// Rỗng = áp dụng mọi công nghệ; nếu có phải là công nghệ xưởng đang bật.
  final List<String> technologyIds;
  final bool? isActive;

  Map<String, dynamic> toJson() => _$CreateQcFailureReasonInputToJson(this);
}

/// `code` không sửa được vì báo cáo gom nhóm theo nó.
@JsonSerializable(createFactory: false)
class UpdateQcFailureReasonInput {
  const UpdateQcFailureReasonInput({
    required this.label,
    required this.category,
    required this.usages,
    this.description,
    required this.technologyIds,
    required this.isActive,
  });

  final String label;
  final QcFailureCategory category;
  final List<FailureReasonUsage> usages;

  /// `null` xoá mô tả.
  @JsonKey(includeIfNull: true)
  final String? description;

  /// Semantics "replace": danh sách này thay toàn bộ mapping cũ. Rỗng = mọi công nghệ.
  final List<String> technologyIds;
  final bool isActive;

  Map<String, dynamic> toJson() => _$UpdateQcFailureReasonInputToJson(this);
}
