// Port từ shared/types/gangsheet.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'gangsheet.g.dart';

@JsonEnum(alwaysCreate: true)
enum FooterTemplateCode {
  @JsonValue('STANDARD')
  standard,
  @JsonValue('COMPACT')
  compact,
  @JsonValue('TRACEABILITY')
  traceability,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum BarcodeFormat {
  @JsonValue('QR')
  qr,
  @JsonValue('CODE128')
  code128,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum OutputFormat {
  @JsonValue('PNG')
  png,
  @JsonValue('__unknown__')
  unknown,
}

/// Cách kích thước biến thể ảnh hưởng tới lúc dựng. `legacy` giữ hành vi trước khi có cấu hình.
@JsonEnum(alwaysCreate: true)
enum GangSheetConfigSource {
  legacy,
  recommended,
  custom,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum GangSheetClusterStatus {
  pending,
  processing,
  completed,
  failed,
  invalidated,
  @JsonValue('__unknown__')
  unknown,
}

/// Tùy chọn ghép tấm cụm được freeze vào snapshot lúc reserve. Các field v3 optional để
/// snapshot cũ (`policyVersion < 3`) vẫn hợp lệ; khi thiếu, BE dùng mặc định cũ
/// (600mm / 15mm / 300DPI / rotate true / fit false / singleRow false).
@JsonSerializable()
class GangSheetClusterPolicy {
  const GangSheetClusterPolicy({
    required this.policyVersion,
    required this.maxItems,
    required this.maxTotalBytes,
    this.outputWidthMm,
    this.marginMm,
    this.outputDpi,
    this.autoRotatePortrait,
    this.resizeToFitWidth,
    this.singleRow,
  });

  factory GangSheetClusterPolicy.fromJson(Map<String, dynamic> json) =>
      _$GangSheetClusterPolicyFromJson(json);

  final int policyVersion;
  final int maxItems;
  final int maxTotalBytes;
  final double? outputWidthMm;
  final double? marginMm;
  final int? outputDpi;
  final bool? autoRotatePortrait;
  final bool? resizeToFitWidth;
  final bool? singleRow;

  Map<String, dynamic> toJson() => _$GangSheetClusterPolicyToJson(this);
}

@JsonSerializable()
class GangSheetCluster {
  const GangSheetCluster({
    required this.id,
    required this.workshopId,
    required this.productionDate,
    required this.clusterSequence,
    required this.status,
    required this.itemCount,
    required this.totalSizeBytes,
    this.firstProductionSequence,
    this.lastProductionSequence,
    required this.attemptCount,
    this.progressStage,
    this.progressCompleted,
    this.progressTotal,
    this.nextAttemptAt,
    this.lastError,
    this.completedAt,
    this.outputUrl,
    this.outputSizeBytes,
    this.policySnapshot,
    this.invalidatedAt,
    this.invalidatedReason,
    required this.createdAt,
    required this.downloadCount,
    this.lastDownloadedAt,
  });

  factory GangSheetCluster.fromJson(Map<String, dynamic> json) =>
      _$GangSheetClusterFromJson(json);

  final String id;
  final String workshopId;
  final String productionDate;
  final int clusterSequence;
  @JsonKey(unknownEnumValue: GangSheetClusterStatus.unknown)
  final GangSheetClusterStatus status;
  final int itemCount;
  final int totalSizeBytes;
  final int? firstProductionSequence;
  final int? lastProductionSequence;
  final int attemptCount;
  @JsonKey(unknownEnumValue: GangSheetClusterProgressStage.unknown)
  final GangSheetClusterProgressStage? progressStage;
  final int? progressCompleted;
  final int? progressTotal;
  final String? nextAttemptAt;
  final String? lastError;
  final String? completedAt;
  final String? outputUrl;
  final int? outputSizeBytes;
  final GangSheetClusterPolicy? policySnapshot;
  final String? invalidatedAt;

  /// `item_unpicked` · `item_cancelled` · `item_refunded` · `item_oversize_changed`…
  final String? invalidatedReason;
  final String createdAt;

  /// Số lần tải đã xác nhận + đánh dấu thủ công của đúng file hiện tại (`outputUrl`).
  /// 0 = chưa tải. Không phải "đã in".
  final int downloadCount;
  final String? lastDownloadedAt;

  Map<String, dynamic> toJson() => _$GangSheetClusterToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum GangSheetClusterDownloadSource {
  download,
  manual,
  @JsonValue('__unknown__')
  unknown,
}

/// Một lần ghi nhận tải file tấm cụm. `manual` = đánh dấu tay — không chứng minh file đã
/// được lưu/in.
@JsonSerializable()
class GangSheetClusterDownload {
  const GangSheetClusterDownload({
    required this.source,
    this.actorName,
    required this.createdAt,
  });

  factory GangSheetClusterDownload.fromJson(Map<String, dynamic> json) =>
      _$GangSheetClusterDownloadFromJson(json);

  @JsonKey(unknownEnumValue: GangSheetClusterDownloadSource.unknown)
  final GangSheetClusterDownloadSource source;
  final String? actorName;
  final String createdAt;

  Map<String, dynamic> toJson() => _$GangSheetClusterDownloadToJson(this);
}

@JsonSerializable(createFactory: false)
class RecordGangSheetClusterDownloadInput {
  const RecordGangSheetClusterDownloadInput({
    required this.source,
    required this.requestKey,
    required this.outputUrl,
  });

  final GangSheetClusterDownloadSource source;

  /// uuid client sinh MỘT lần cho mỗi thao tác — gửi lại cùng key không ghi trùng.
  final String requestKey;

  /// File client đã tải/đánh dấu — server từ chối nếu khác file hiện tại của tấm.
  final String outputUrl;

  Map<String, dynamic> toJson() =>
      _$RecordGangSheetClusterDownloadInputToJson(this);
}

@JsonSerializable()
class RecordGangSheetClusterDownloadResult {
  const RecordGangSheetClusterDownloadResult({
    required this.clusterId,
    required this.recorded,
    required this.downloadCount,
    this.lastDownloadedAt,
  });

  factory RecordGangSheetClusterDownloadResult.fromJson(
    Map<String, dynamic> json,
  ) => _$RecordGangSheetClusterDownloadResultFromJson(json);

  final String clusterId;

  /// `false` = `requestKey` đã ghi trước đó (gửi lại) — không cộng thêm.
  final bool recorded;
  final int downloadCount;
  final String? lastDownloadedAt;

  Map<String, dynamic> toJson() =>
      _$RecordGangSheetClusterDownloadResultToJson(this);
}

@JsonSerializable()
class GangSheetClusterItem {
  const GangSheetClusterItem({
    required this.itemSequence,
    required this.designId,
    required this.renderFingerprint,
    required this.identityOk,
    this.orderCode,
    this.printPosition,
    this.productName,
    required this.orderId,
    required this.orderItemId,
    required this.productionSequence,
    required this.lineSequence,
    required this.positionSequence,
    required this.gangsheetUrl,
    required this.gangsheetSizeBytes,
    required this.isPrintOversize,
  });

  factory GangSheetClusterItem.fromJson(Map<String, dynamic> json) =>
      _$GangSheetClusterItemFromJson(json);

  final int itemSequence;
  final String designId;
  final String renderFingerprint;

  /// `false` = design/dòng/đơn không còn khớp hoặc đã huỷ — tấm cụm này không được ghép lại.
  final bool identityOk;
  final String? orderCode;
  final String? printPosition;
  final String? productName;
  final String orderId;
  final String orderItemId;
  final int productionSequence;
  final int lineSequence;
  final int positionSequence;
  final String gangsheetUrl;
  final int gangsheetSizeBytes;
  final bool isPrintOversize;

  Map<String, dynamic> toJson() => _$GangSheetClusterItemToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum GangSheetClusterProgressStage {
  @JsonValue('downloading_images')
  downloadingImages,
  @JsonValue('processing_images')
  processingImages,
  merging,
  uploading,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class GangSheetClusterSummary {
  const GangSheetClusterSummary({
    required this.pending,
    required this.processing,
    required this.completed,
    required this.failed,
    required this.invalidated,
    required this.notDownloaded,
  });

  factory GangSheetClusterSummary.fromJson(Map<String, dynamic> json) =>
      _$GangSheetClusterSummaryFromJson(json);

  final int pending;
  final int processing;
  final int completed;
  final int failed;
  final int invalidated;

  /// Tấm `completed` trong cùng phạm vi mà file hiện tại chưa được tải/đánh dấu lần nào.
  final int notDownloaded;

  Map<String, dynamic> toJson() => _$GangSheetClusterSummaryToJson(this);
}

/// Lượt dựng tấm in per-design hiện hành đang tồn trong toàn xưởng — không theo ngày/tìm kiếm
/// của danh sách tấm cụm. Dựng xong mới được ghép.
@JsonSerializable()
class GangSheetRenderSummary {
  const GangSheetRenderSummary({
    required this.pending,
    required this.processing,
    required this.failed,
    required this.rebuildFailed,
  });

  factory GangSheetRenderSummary.fromJson(Map<String, dynamic> json) =>
      _$GangSheetRenderSummaryFromJson(json);

  final int pending;
  final int processing;
  final int failed;

  /// Tạo lại / Re-Design thất bại chưa xử lý — tách khỏi `failed` vì bản Re-Design chưa công
  /// bố không phải lượt hiện hành; file đang dùng (nếu có) vẫn được giữ.
  final int rebuildFailed;

  Map<String, dynamic> toJson() => _$GangSheetRenderSummaryToJson(this);
}

/// Trạng thái vùng in đang chặn thứ tự ghép.
@JsonEnum(alwaysCreate: true)
enum GangSheetClusterBlockerStatus {
  pending,
  failed,
  ambiguous,
  missing,
  ready,
  @JsonValue('__unknown__')
  unknown,
}

/// Vùng in DTF đang CHẶN thứ tự ghép: planner không vượt qua nó, các vùng sẵn sàng phía sau
/// phải chờ. `status`: pending (chưa dựng xong/chưa chốt) · failed (dựng lỗi) · ambiguous
/// (nhiều file) · missing.
@JsonSerializable()
class GangSheetClusterBlocker {
  const GangSheetClusterBlocker({
    required this.productionDate,
    required this.orderId,
    required this.orderItemId,
    this.orderCode,
    this.productName,
    this.designId,
    this.printPosition,
    required this.productionSequence,
    required this.lineSequence,
    required this.positionSequence,
    required this.status,
    required this.readyBefore,
    required this.readyBehind,
    this.renderStatus,
    this.renderAttemptCount,
    this.renderLastError,
    required this.renderArtifactCurrent,
  });

  factory GangSheetClusterBlocker.fromJson(Map<String, dynamic> json) =>
      _$GangSheetClusterBlockerFromJson(json);

  final String productionDate;
  final String orderId;
  final String orderItemId;
  final String? orderCode;
  final String? productName;
  final String? designId;
  final String? printPosition;
  final int productionSequence;
  final int lineSequence;
  final int positionSequence;
  @JsonKey(unknownEnumValue: GangSheetClusterBlockerStatus.unknown)
  final GangSheetClusterBlockerStatus status;

  /// Số vùng sẵn sàng đứng trước (đã/đang được gom).
  final int readyBefore;

  /// Số vùng sẵn sàng phía sau đang phải chờ vì dòng này.
  final int readyBehind;
  final String? renderStatus;
  final int? renderAttemptCount;
  final String? renderLastError;

  /// `true` chỉ khi artifact có URL và render fingerprint khớp fingerprint hiện hành.
  final bool renderArtifactCurrent;

  Map<String, dynamic> toJson() => _$GangSheetClusterBlockerToJson(this);
}

PaginatedData<GangSheetCluster> _clustersFromJson(Object? json) =>
    PaginatedData.fromJson(json, GangSheetCluster.fromJson);

Map<String, dynamic> _clustersToJson(PaginatedData<GangSheetCluster> data) => {
  'items': data.items.map((e) => e.toJson()).toList(),
  'page': data.page,
  'pageSize': data.pageSize,
  'totalCount': data.totalCount,
  'totalPages': data.totalPages,
};

@JsonSerializable()
class GangSheetClusterMonitor {
  const GangSheetClusterMonitor({
    required this.clusters,
    required this.summary,
    this.blocker,
    required this.renderSummary,
  });

  factory GangSheetClusterMonitor.fromJson(Map<String, dynamic> json) =>
      _$GangSheetClusterMonitorFromJson(json);

  /// Trang hiện tại theo bộ lọc (kể cả trạng thái).
  @JsonKey(fromJson: _clustersFromJson, toJson: _clustersToJson)
  final PaginatedData<GangSheetCluster> clusters;

  /// Số tấm theo trạng thái trong cùng phạm vi xưởng + ngày + tìm kiếm (không áp bộ lọc
  /// trạng thái).
  final GangSheetClusterSummary summary;
  final GangSheetClusterBlocker? blocker;
  final GangSheetRenderSummary renderSummary;

  Map<String, dynamic> toJson() => _$GangSheetClusterMonitorToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum GangSheetClusterSort { production, newest }

@JsonSerializable(createFactory: false)
class GangSheetClusterListParams {
  const GangSheetClusterListParams({
    this.fromDate,
    this.toDate,
    this.status,
    this.search,
    this.sort,
    this.downloaded,
    this.page,
    this.pageSize,
  });

  final String? fromDate;
  final String? toDate;
  final GangSheetClusterStatus? status;
  final String? search;
  final GangSheetClusterSort? sort;

  /// Chỉ áp cho tấm `completed`: `yes` = file hiện tại đã tải ≥1 lần, `no` = chưa lần nào.
  final GangSheetClusterDownloadFilter? downloaded;
  final int? page;
  final int? pageSize;

  Map<String, dynamic> toJson() => _$GangSheetClusterListParamsToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum GangSheetClusterDownloadFilter { yes, no }

@JsonSerializable()
class RetryGangSheetClusterResult {
  const RetryGangSheetClusterResult({
    required this.clusterId,
    required this.status,
  });

  factory RetryGangSheetClusterResult.fromJson(Map<String, dynamic> json) =>
      _$RetryGangSheetClusterResultFromJson(json);

  final String clusterId;

  /// Luôn là `pending`.
  final String status;

  Map<String, dynamic> toJson() => _$RetryGangSheetClusterResultToJson(this);
}

/// Đối chiếu toàn vẹn BE tính lại từ dữ liệu hiện tại (cùng luật worker kiểm trước khi ghép).
/// Chỉ chứng minh danh sách item, không nói gì về chất lượng ảnh. `null` với tấm huỷ hiệu lực.
@JsonSerializable()
class GangSheetClusterIntegrity {
  const GangSheetClusterIntegrity({
    required this.expectedItemCount,
    required this.itemCount,
    this.manifestError,
    required this.identityMismatchCount,
  });

  factory GangSheetClusterIntegrity.fromJson(Map<String, dynamic> json) =>
      _$GangSheetClusterIntegrityFromJson(json);

  /// `item_count` planner đã reserve.
  final int expectedItemCount;

  /// Số item đang có trong manifest.
  final int itemCount;

  /// `null` = danh sách hợp lệ; ngược lại là mã lỗi (`cluster_item_sequence_invalid`…).
  final String? manifestError;
  final int identityMismatchCount;

  Map<String, dynamic> toJson() => _$GangSheetClusterIntegrityToJson(this);
}

@JsonSerializable()
class GangSheetClusterDetail extends GangSheetCluster {
  const GangSheetClusterDetail({
    required super.id,
    required super.workshopId,
    required super.productionDate,
    required super.clusterSequence,
    required super.status,
    required super.itemCount,
    required super.totalSizeBytes,
    super.firstProductionSequence,
    super.lastProductionSequence,
    required super.attemptCount,
    super.progressStage,
    super.progressCompleted,
    super.progressTotal,
    super.nextAttemptAt,
    super.lastError,
    super.completedAt,
    super.outputUrl,
    super.outputSizeBytes,
    super.policySnapshot,
    super.invalidatedAt,
    super.invalidatedReason,
    required super.createdAt,
    required super.downloadCount,
    super.lastDownloadedAt,
    required this.items,
    this.integrity,
    required this.downloads,
  });

  factory GangSheetClusterDetail.fromJson(Map<String, dynamic> json) =>
      _$GangSheetClusterDetailFromJson(json);

  final List<GangSheetClusterItem> items;
  final GangSheetClusterIntegrity? integrity;

  /// Lịch sử tải của file hiện tại, mới nhất trước (có giới hạn).
  final List<GangSheetClusterDownload> downloads;

  @override
  Map<String, dynamic> toJson() => _$GangSheetClusterDetailToJson(this);
}

@JsonSerializable()
class RetryGangSheetResult {
  const RetryGangSheetResult({required this.requeued});

  factory RetryGangSheetResult.fromJson(Map<String, dynamic> json) =>
      _$RetryGangSheetResultFromJson(json);

  final int requeued;

  Map<String, dynamic> toJson() => _$RetryGangSheetResultToJson(this);
}

@JsonSerializable()
class WorkshopGangSheetSettings {
  const WorkshopGangSheetSettings({
    required this.id,
    required this.workshopId,
    required this.enabled,
    required this.enableDtf,
    required this.enableDtg,
    required this.footerTemplateCode,
    required this.barcodeFormat,
    required this.outputFormat,
    required this.outputDpi,
    required this.allowCustomSize,
    required this.autoRotateLandscape,
    required this.autoCrop,
    required this.autoClusterEnabled,
    required this.clusterMaxItems,
    required this.clusterMaxTotalBytes,
    required this.clusterOutputWidthMm,
    required this.clusterMarginMm,
    required this.clusterOutputDpi,
    required this.clusterAutoRotatePortrait,
    required this.clusterResizeToFitWidth,
    required this.clusterSingleRow,
    required this.settingsVersion,
    required this.createdAt,
    required this.updatedAt,
    this.dtgAvailable,
  });

  factory WorkshopGangSheetSettings.fromJson(Map<String, dynamic> json) =>
      _$WorkshopGangSheetSettingsFromJson(json);

  final String id;
  final String workshopId;
  final bool enabled;
  final bool enableDtf;
  final bool enableDtg;
  @JsonKey(unknownEnumValue: FooterTemplateCode.unknown)
  final FooterTemplateCode footerTemplateCode;
  @JsonKey(unknownEnumValue: BarcodeFormat.unknown)
  final BarcodeFormat barcodeFormat;
  @JsonKey(unknownEnumValue: OutputFormat.unknown)
  final OutputFormat outputFormat;
  final int outputDpi;
  final bool allowCustomSize;
  final bool autoRotateLandscape;
  final bool autoCrop;
  final bool autoClusterEnabled;
  final int clusterMaxItems;
  final int clusterMaxTotalBytes;

  // Tùy chọn ghép tấm cụm theo xưởng.
  final double clusterOutputWidthMm;
  final double clusterMarginMm;
  final int clusterOutputDpi;
  final bool clusterAutoRotatePortrait;
  final bool clusterResizeToFitWidth;
  final bool clusterSingleRow;
  final int settingsVersion;
  final String createdAt;
  final String updatedAt;

  /// Chỉ có ở GET: hệ thống đã bật dựng GangSheet DTG chưa. `false` thì không bật được DTG
  /// cho xưởng và design DTG không có lệnh dựng.
  final bool? dtgAvailable;

  Map<String, dynamic> toJson() => _$WorkshopGangSheetSettingsToJson(this);
}

/// Sửa một phần cấu hình GangSheet của xưởng: field bỏ trống là giữ nguyên.
@JsonSerializable(createFactory: false)
class WorkshopGangSheetSettingsPatch {
  const WorkshopGangSheetSettingsPatch({
    this.enabled,
    this.enableDtf,
    this.enableDtg,
    this.footerTemplateCode,
    this.barcodeFormat,
    this.autoClusterEnabled,
    this.allowCustomSize,
    this.autoRotateLandscape,
    this.autoCrop,
    this.clusterMaxItems,
    this.clusterMaxTotalBytes,
    this.clusterOutputWidthMm,
    this.clusterMarginMm,
    this.clusterOutputDpi,
    this.clusterAutoRotatePortrait,
    this.clusterResizeToFitWidth,
    this.clusterSingleRow,
  });

  final bool? enabled;
  final bool? enableDtf;
  final bool? enableDtg;
  final FooterTemplateCode? footerTemplateCode;
  final BarcodeFormat? barcodeFormat;
  final bool? autoClusterEnabled;
  final bool? allowCustomSize;
  final bool? autoRotateLandscape;
  final bool? autoCrop;
  final int? clusterMaxItems;
  final int? clusterMaxTotalBytes;
  final double? clusterOutputWidthMm;
  final double? clusterMarginMm;
  final int? clusterOutputDpi;
  final bool? clusterAutoRotatePortrait;
  final bool? clusterResizeToFitWidth;
  final bool? clusterSingleRow;

  Map<String, dynamic> toJson() => _$WorkshopGangSheetSettingsPatchToJson(this);
}

@JsonSerializable()
class GangSheetFooterTemplate {
  const GangSheetFooterTemplate({required this.code, required this.name});

  factory GangSheetFooterTemplate.fromJson(Map<String, dynamic> json) =>
      _$GangSheetFooterTemplateFromJson(json);

  @JsonKey(unknownEnumValue: FooterTemplateCode.unknown)
  final FooterTemplateCode code;
  final String name;

  Map<String, dynamic> toJson() => _$GangSheetFooterTemplateToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum GangSheetRenderJobStatus {
  pending,
  processing,
  completed,
  failed,
  superseded,
  cancelled,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum GangSheetManualRebuildJobStatus {
  pending,
  processing,
  completed,
  failed,
  superseded,
  cancelled,
  @JsonValue('__unknown__')
  unknown,
}

/// Kết quả công bố một lượt dựng. Dùng chung cho `GangSheetRenderJobRow.publicationStatus`
/// (cùng tập giá trị).
@JsonEnum(alwaysCreate: true)
enum GangSheetManualRebuildPublicationStatus {
  pending,
  published,
  blocked,
  superseded,
  @JsonValue('__unknown__')
  unknown,
}

/// Một lượt dựng lại thủ công (bất biến) và kết quả công bố của nó.
@JsonSerializable()
class GangSheetManualRebuildJob {
  const GangSheetManualRebuildJob({
    required this.jobId,
    required this.jobKind,
    required this.orderId,
    required this.orderItemId,
    required this.designId,
    required this.status,
    required this.renderFingerprint,
    this.progressStage,
    this.progressCompleted,
    this.progressTotal,
    required this.attemptCount,
    this.lastError,
    required this.publicationStatus,
    this.reasonCode,
    this.artifactUrl,
    this.artifactSizeBytes,
    this.previousArtifactUrl,
    this.currentArtifactUrl,
    required this.requestedBy,
    this.requestedByName,
    required this.requestReason,
    required this.requestKey,
    required this.requestedAt,
    this.renderedAt,
    this.publishedAt,
    this.completedAt,
  });

  factory GangSheetManualRebuildJob.fromJson(Map<String, dynamic> json) =>
      _$GangSheetManualRebuildJobFromJson(json);

  final String jobId;

  /// Luôn là `manual`.
  final String jobKind;
  final String orderId;
  final String orderItemId;
  final String designId;
  @JsonKey(unknownEnumValue: GangSheetManualRebuildJobStatus.unknown)
  final GangSheetManualRebuildJobStatus status;
  final String renderFingerprint;
  final String? progressStage;
  final int? progressCompleted;
  final int? progressTotal;
  final int attemptCount;
  final String? lastError;
  @JsonKey(unknownEnumValue: GangSheetManualRebuildPublicationStatus.unknown)
  final GangSheetManualRebuildPublicationStatus publicationStatus;
  final String? reasonCode;
  final String? artifactUrl;
  final int? artifactSizeBytes;
  final String? previousArtifactUrl;
  final String? currentArtifactUrl;
  final String requestedBy;
  final String? requestedByName;
  final String requestReason;
  final String requestKey;
  final String requestedAt;
  final String? renderedAt;
  final String? publishedAt;
  final String? completedAt;

  Map<String, dynamic> toJson() => _$GangSheetManualRebuildJobToJson(this);
}

@JsonSerializable()
class GangSheetManualRebuildCapability {
  const GangSheetManualRebuildCapability({
    required this.enabled,
    required this.eligible,
    this.reasonCode,
    this.activeJob,
  });

  factory GangSheetManualRebuildCapability.fromJson(
    Map<String, dynamic> json,
  ) => _$GangSheetManualRebuildCapabilityFromJson(json);

  final bool enabled;
  final bool eligible;
  final String? reasonCode;
  final GangSheetManualRebuildJob? activeJob;

  Map<String, dynamic> toJson() =>
      _$GangSheetManualRebuildCapabilityToJson(this);
}

@JsonSerializable(createFactory: false)
class CreateGangSheetManualRebuildInput {
  const CreateGangSheetManualRebuildInput({
    required this.designId,
    required this.reason,
    required this.requestKey,
  });

  final String designId;
  final String reason;
  final String requestKey;

  Map<String, dynamic> toJson() =>
      _$CreateGangSheetManualRebuildInputToJson(this);
}

/// Mức sẵn sàng GangSheet của MỘT thiết kế — cùng nguồn với cổng Pick / Xuất phôi.
/// `noJob` = đủ điều kiện nhưng CHƯA có lệnh dựng cho fingerprint hiện hành (vòng đối soát
/// tự tạo lại) — không phải "đang dựng"; `pending` = có lệnh, chờ worker; `processing` =
/// worker đang dựng.
@JsonEnum(alwaysCreate: true)
enum GangSheetReadinessStatus {
  @JsonValue('not_required')
  notRequired,
  ready,
  pending,
  processing,
  @JsonValue('no_job')
  noJob,
  failed,
  @JsonValue('config_error')
  configError,
  @JsonValue('__unknown__')
  unknown,
}

/// Một thiết kế đủ điều kiện mà chưa có lệnh dựng hiện hành (đã kiểm lại bằng cổng thật).
@JsonSerializable()
class GangSheetMissingJobRow {
  const GangSheetMissingJobRow({
    required this.designId,
    required this.orderId,
    required this.orderCode,
    required this.orderItemId,
    required this.lineSequence,
    required this.position,
    required this.status,
  });

  factory GangSheetMissingJobRow.fromJson(Map<String, dynamic> json) =>
      _$GangSheetMissingJobRowFromJson(json);

  final String designId;
  final String orderId;
  final String orderCode;
  final String orderItemId;
  final int lineSequence;
  final String position;
  @JsonKey(unknownEnumValue: GangSheetReadinessStatus.unknown)
  final GangSheetReadinessStatus status;

  Map<String, dynamic> toJson() => _$GangSheetMissingJobRowToJson(this);
}

/// Danh sách thiết kế thiếu lệnh dựng của xưởng — có giới hạn; `truncated` = còn ứng viên
/// chưa xét trong lần gọi này.
@JsonSerializable()
class GangSheetMissingJobList {
  const GangSheetMissingJobList({
    required this.items,
    required this.limit,
    required this.truncated,
  });

  factory GangSheetMissingJobList.fromJson(Map<String, dynamic> json) =>
      _$GangSheetMissingJobListFromJson(json);

  final List<GangSheetMissingJobRow> items;
  final int limit;
  final bool truncated;

  Map<String, dynamic> toJson() => _$GangSheetMissingJobListToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum GangSheetRenderJobKind {
  auto,
  manual,
  redesign,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class GangSheetRenderJobRow {
  const GangSheetRenderJobRow({
    required this.id,
    required this.jobKind,
    this.publicationStatus,
    this.requestedByName,
    this.requestReason,
    required this.orderId,
    required this.orderCode,
    required this.orderItemId,
    required this.designId,
    this.position,
    this.technologyCode,
    required this.lineSequence,
    required this.status,
    this.progressStage,
    this.progressCompleted,
    this.progressTotal,
    required this.isCurrent,
    required this.attemptCount,
    this.nextAttemptAt,
    this.startedAt,
    this.completedAt,
    this.gangsheetUrl,
    this.lastError,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GangSheetRenderJobRow.fromJson(Map<String, dynamic> json) =>
      _$GangSheetRenderJobRowFromJson(json);

  final String id;
  @JsonKey(unknownEnumValue: GangSheetRenderJobKind.unknown)
  final GangSheetRenderJobKind jobKind;
  @JsonKey(unknownEnumValue: GangSheetManualRebuildPublicationStatus.unknown)
  final GangSheetManualRebuildPublicationStatus? publicationStatus;
  final String? requestedByName;
  final String? requestReason;
  final String orderId;
  final String orderCode;
  final String orderItemId;
  final String designId;
  final String? position;
  final String? technologyCode;
  final int lineSequence;
  @JsonKey(unknownEnumValue: GangSheetRenderJobStatus.unknown)
  final GangSheetRenderJobStatus status;
  @JsonKey(unknownEnumValue: GangSheetRenderProgressStage.unknown)
  final GangSheetRenderProgressStage? progressStage;
  final int? progressCompleted;
  final int? progressTotal;
  final bool isCurrent;
  final int attemptCount;
  final String? nextAttemptAt;
  final String? startedAt;
  final String? completedAt;

  /// Tệp của đúng generation job này (job hoàn tất và artifact đang lưu là của nó);
  /// job khác / cũ → `null`.
  final String? gangsheetUrl;
  final String? lastError;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$GangSheetRenderJobRowToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum GangSheetRenderProgressStage {
  @JsonValue('downloading_design')
  downloadingDesign,
  @JsonValue('downloading_mockup')
  downloadingMockup,
  @JsonValue('processing_image')
  processingImage,
  @JsonValue('rendering_footer')
  renderingFooter,
  @JsonValue('composing_png')
  composingPng,
  uploading,
  @JsonValue('__unknown__')
  unknown,
}
