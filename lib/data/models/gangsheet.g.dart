// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gangsheet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GangSheetClusterPolicy _$GangSheetClusterPolicyFromJson(
  Map<String, dynamic> json,
) => GangSheetClusterPolicy(
  policyVersion: (json['policyVersion'] as num).toInt(),
  maxItems: (json['maxItems'] as num).toInt(),
  maxTotalBytes: (json['maxTotalBytes'] as num).toInt(),
  outputWidthMm: (json['outputWidthMm'] as num?)?.toDouble(),
  marginMm: (json['marginMm'] as num?)?.toDouble(),
  outputDpi: (json['outputDpi'] as num?)?.toInt(),
  autoRotatePortrait: json['autoRotatePortrait'] as bool?,
  resizeToFitWidth: json['resizeToFitWidth'] as bool?,
  singleRow: json['singleRow'] as bool?,
);

Map<String, dynamic> _$GangSheetClusterPolicyToJson(
  GangSheetClusterPolicy instance,
) => <String, dynamic>{
  'policyVersion': instance.policyVersion,
  'maxItems': instance.maxItems,
  'maxTotalBytes': instance.maxTotalBytes,
  'outputWidthMm': ?instance.outputWidthMm,
  'marginMm': ?instance.marginMm,
  'outputDpi': ?instance.outputDpi,
  'autoRotatePortrait': ?instance.autoRotatePortrait,
  'resizeToFitWidth': ?instance.resizeToFitWidth,
  'singleRow': ?instance.singleRow,
};

GangSheetCluster _$GangSheetClusterFromJson(Map<String, dynamic> json) =>
    GangSheetCluster(
      id: json['id'] as String,
      workshopId: json['workshopId'] as String,
      productionDate: json['productionDate'] as String,
      clusterSequence: (json['clusterSequence'] as num).toInt(),
      status: $enumDecode(
        _$GangSheetClusterStatusEnumMap,
        json['status'],
        unknownValue: GangSheetClusterStatus.unknown,
      ),
      itemCount: (json['itemCount'] as num).toInt(),
      totalSizeBytes: (json['totalSizeBytes'] as num).toInt(),
      firstProductionSequence: (json['firstProductionSequence'] as num?)
          ?.toInt(),
      lastProductionSequence: (json['lastProductionSequence'] as num?)?.toInt(),
      attemptCount: (json['attemptCount'] as num).toInt(),
      progressStage: $enumDecodeNullable(
        _$GangSheetClusterProgressStageEnumMap,
        json['progressStage'],
        unknownValue: GangSheetClusterProgressStage.unknown,
      ),
      progressCompleted: (json['progressCompleted'] as num?)?.toInt(),
      progressTotal: (json['progressTotal'] as num?)?.toInt(),
      nextAttemptAt: json['nextAttemptAt'] as String?,
      lastError: json['lastError'] as String?,
      completedAt: json['completedAt'] as String?,
      outputUrl: json['outputUrl'] as String?,
      outputSizeBytes: (json['outputSizeBytes'] as num?)?.toInt(),
      policySnapshot: json['policySnapshot'] == null
          ? null
          : GangSheetClusterPolicy.fromJson(
              json['policySnapshot'] as Map<String, dynamic>,
            ),
      invalidatedAt: json['invalidatedAt'] as String?,
      invalidatedReason: json['invalidatedReason'] as String?,
      createdAt: json['createdAt'] as String,
      downloadCount: (json['downloadCount'] as num).toInt(),
      lastDownloadedAt: json['lastDownloadedAt'] as String?,
    );

Map<String, dynamic> _$GangSheetClusterToJson(GangSheetCluster instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workshopId': instance.workshopId,
      'productionDate': instance.productionDate,
      'clusterSequence': instance.clusterSequence,
      'status': _$GangSheetClusterStatusEnumMap[instance.status]!,
      'itemCount': instance.itemCount,
      'totalSizeBytes': instance.totalSizeBytes,
      'firstProductionSequence': ?instance.firstProductionSequence,
      'lastProductionSequence': ?instance.lastProductionSequence,
      'attemptCount': instance.attemptCount,
      'progressStage':
          ?_$GangSheetClusterProgressStageEnumMap[instance.progressStage],
      'progressCompleted': ?instance.progressCompleted,
      'progressTotal': ?instance.progressTotal,
      'nextAttemptAt': ?instance.nextAttemptAt,
      'lastError': ?instance.lastError,
      'completedAt': ?instance.completedAt,
      'outputUrl': ?instance.outputUrl,
      'outputSizeBytes': ?instance.outputSizeBytes,
      'policySnapshot': ?instance.policySnapshot?.toJson(),
      'invalidatedAt': ?instance.invalidatedAt,
      'invalidatedReason': ?instance.invalidatedReason,
      'createdAt': instance.createdAt,
      'downloadCount': instance.downloadCount,
      'lastDownloadedAt': ?instance.lastDownloadedAt,
    };

const _$GangSheetClusterStatusEnumMap = {
  GangSheetClusterStatus.pending: 'pending',
  GangSheetClusterStatus.processing: 'processing',
  GangSheetClusterStatus.completed: 'completed',
  GangSheetClusterStatus.failed: 'failed',
  GangSheetClusterStatus.invalidated: 'invalidated',
  GangSheetClusterStatus.unknown: '__unknown__',
};

const _$GangSheetClusterProgressStageEnumMap = {
  GangSheetClusterProgressStage.downloadingImages: 'downloading_images',
  GangSheetClusterProgressStage.processingImages: 'processing_images',
  GangSheetClusterProgressStage.merging: 'merging',
  GangSheetClusterProgressStage.uploading: 'uploading',
  GangSheetClusterProgressStage.unknown: '__unknown__',
};

GangSheetClusterDownload _$GangSheetClusterDownloadFromJson(
  Map<String, dynamic> json,
) => GangSheetClusterDownload(
  source: $enumDecode(
    _$GangSheetClusterDownloadSourceEnumMap,
    json['source'],
    unknownValue: GangSheetClusterDownloadSource.unknown,
  ),
  actorName: json['actorName'] as String?,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$GangSheetClusterDownloadToJson(
  GangSheetClusterDownload instance,
) => <String, dynamic>{
  'source': _$GangSheetClusterDownloadSourceEnumMap[instance.source]!,
  'actorName': ?instance.actorName,
  'createdAt': instance.createdAt,
};

const _$GangSheetClusterDownloadSourceEnumMap = {
  GangSheetClusterDownloadSource.download: 'download',
  GangSheetClusterDownloadSource.manual: 'manual',
  GangSheetClusterDownloadSource.unknown: '__unknown__',
};

Map<String, dynamic> _$RecordGangSheetClusterDownloadInputToJson(
  RecordGangSheetClusterDownloadInput instance,
) => <String, dynamic>{
  'source': _$GangSheetClusterDownloadSourceEnumMap[instance.source]!,
  'requestKey': instance.requestKey,
  'outputUrl': instance.outputUrl,
};

RecordGangSheetClusterDownloadResult
_$RecordGangSheetClusterDownloadResultFromJson(Map<String, dynamic> json) =>
    RecordGangSheetClusterDownloadResult(
      clusterId: json['clusterId'] as String,
      recorded: json['recorded'] as bool,
      downloadCount: (json['downloadCount'] as num).toInt(),
      lastDownloadedAt: json['lastDownloadedAt'] as String?,
    );

Map<String, dynamic> _$RecordGangSheetClusterDownloadResultToJson(
  RecordGangSheetClusterDownloadResult instance,
) => <String, dynamic>{
  'clusterId': instance.clusterId,
  'recorded': instance.recorded,
  'downloadCount': instance.downloadCount,
  'lastDownloadedAt': ?instance.lastDownloadedAt,
};

GangSheetClusterItem _$GangSheetClusterItemFromJson(
  Map<String, dynamic> json,
) => GangSheetClusterItem(
  itemSequence: (json['itemSequence'] as num).toInt(),
  designId: json['designId'] as String,
  renderFingerprint: json['renderFingerprint'] as String,
  identityOk: json['identityOk'] as bool,
  orderCode: json['orderCode'] as String?,
  printPosition: json['printPosition'] as String?,
  productName: json['productName'] as String?,
  orderId: json['orderId'] as String,
  orderItemId: json['orderItemId'] as String,
  productionSequence: (json['productionSequence'] as num).toInt(),
  lineSequence: (json['lineSequence'] as num).toInt(),
  positionSequence: (json['positionSequence'] as num).toInt(),
  gangsheetUrl: json['gangsheetUrl'] as String,
  gangsheetSizeBytes: (json['gangsheetSizeBytes'] as num).toInt(),
  isPrintOversize: json['isPrintOversize'] as bool,
);

Map<String, dynamic> _$GangSheetClusterItemToJson(
  GangSheetClusterItem instance,
) => <String, dynamic>{
  'itemSequence': instance.itemSequence,
  'designId': instance.designId,
  'renderFingerprint': instance.renderFingerprint,
  'identityOk': instance.identityOk,
  'orderCode': ?instance.orderCode,
  'printPosition': ?instance.printPosition,
  'productName': ?instance.productName,
  'orderId': instance.orderId,
  'orderItemId': instance.orderItemId,
  'productionSequence': instance.productionSequence,
  'lineSequence': instance.lineSequence,
  'positionSequence': instance.positionSequence,
  'gangsheetUrl': instance.gangsheetUrl,
  'gangsheetSizeBytes': instance.gangsheetSizeBytes,
  'isPrintOversize': instance.isPrintOversize,
};

GangSheetClusterSummary _$GangSheetClusterSummaryFromJson(
  Map<String, dynamic> json,
) => GangSheetClusterSummary(
  pending: (json['pending'] as num).toInt(),
  processing: (json['processing'] as num).toInt(),
  completed: (json['completed'] as num).toInt(),
  failed: (json['failed'] as num).toInt(),
  invalidated: (json['invalidated'] as num).toInt(),
  notDownloaded: (json['notDownloaded'] as num).toInt(),
);

Map<String, dynamic> _$GangSheetClusterSummaryToJson(
  GangSheetClusterSummary instance,
) => <String, dynamic>{
  'pending': instance.pending,
  'processing': instance.processing,
  'completed': instance.completed,
  'failed': instance.failed,
  'invalidated': instance.invalidated,
  'notDownloaded': instance.notDownloaded,
};

GangSheetRenderSummary _$GangSheetRenderSummaryFromJson(
  Map<String, dynamic> json,
) => GangSheetRenderSummary(
  pending: (json['pending'] as num).toInt(),
  processing: (json['processing'] as num).toInt(),
  failed: (json['failed'] as num).toInt(),
  rebuildFailed: (json['rebuildFailed'] as num).toInt(),
);

Map<String, dynamic> _$GangSheetRenderSummaryToJson(
  GangSheetRenderSummary instance,
) => <String, dynamic>{
  'pending': instance.pending,
  'processing': instance.processing,
  'failed': instance.failed,
  'rebuildFailed': instance.rebuildFailed,
};

GangSheetClusterBlocker _$GangSheetClusterBlockerFromJson(
  Map<String, dynamic> json,
) => GangSheetClusterBlocker(
  productionDate: json['productionDate'] as String,
  orderId: json['orderId'] as String,
  orderItemId: json['orderItemId'] as String,
  orderCode: json['orderCode'] as String?,
  productName: json['productName'] as String?,
  designId: json['designId'] as String?,
  printPosition: json['printPosition'] as String?,
  productionSequence: (json['productionSequence'] as num).toInt(),
  lineSequence: (json['lineSequence'] as num).toInt(),
  positionSequence: (json['positionSequence'] as num).toInt(),
  status: $enumDecode(
    _$GangSheetClusterBlockerStatusEnumMap,
    json['status'],
    unknownValue: GangSheetClusterBlockerStatus.unknown,
  ),
  readyBefore: (json['readyBefore'] as num).toInt(),
  readyBehind: (json['readyBehind'] as num).toInt(),
  renderStatus: json['renderStatus'] as String?,
  renderAttemptCount: (json['renderAttemptCount'] as num?)?.toInt(),
  renderLastError: json['renderLastError'] as String?,
  renderArtifactCurrent: json['renderArtifactCurrent'] as bool,
);

Map<String, dynamic> _$GangSheetClusterBlockerToJson(
  GangSheetClusterBlocker instance,
) => <String, dynamic>{
  'productionDate': instance.productionDate,
  'orderId': instance.orderId,
  'orderItemId': instance.orderItemId,
  'orderCode': ?instance.orderCode,
  'productName': ?instance.productName,
  'designId': ?instance.designId,
  'printPosition': ?instance.printPosition,
  'productionSequence': instance.productionSequence,
  'lineSequence': instance.lineSequence,
  'positionSequence': instance.positionSequence,
  'status': _$GangSheetClusterBlockerStatusEnumMap[instance.status]!,
  'readyBefore': instance.readyBefore,
  'readyBehind': instance.readyBehind,
  'renderStatus': ?instance.renderStatus,
  'renderAttemptCount': ?instance.renderAttemptCount,
  'renderLastError': ?instance.renderLastError,
  'renderArtifactCurrent': instance.renderArtifactCurrent,
};

const _$GangSheetClusterBlockerStatusEnumMap = {
  GangSheetClusterBlockerStatus.pending: 'pending',
  GangSheetClusterBlockerStatus.failed: 'failed',
  GangSheetClusterBlockerStatus.ambiguous: 'ambiguous',
  GangSheetClusterBlockerStatus.missing: 'missing',
  GangSheetClusterBlockerStatus.ready: 'ready',
  GangSheetClusterBlockerStatus.unknown: '__unknown__',
};

GangSheetClusterMonitor _$GangSheetClusterMonitorFromJson(
  Map<String, dynamic> json,
) => GangSheetClusterMonitor(
  clusters: _clustersFromJson(json['clusters']),
  summary: GangSheetClusterSummary.fromJson(
    json['summary'] as Map<String, dynamic>,
  ),
  blocker: json['blocker'] == null
      ? null
      : GangSheetClusterBlocker.fromJson(
          json['blocker'] as Map<String, dynamic>,
        ),
  renderSummary: GangSheetRenderSummary.fromJson(
    json['renderSummary'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$GangSheetClusterMonitorToJson(
  GangSheetClusterMonitor instance,
) => <String, dynamic>{
  'clusters': _clustersToJson(instance.clusters),
  'summary': instance.summary.toJson(),
  'blocker': ?instance.blocker?.toJson(),
  'renderSummary': instance.renderSummary.toJson(),
};

Map<String, dynamic> _$GangSheetClusterListParamsToJson(
  GangSheetClusterListParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'status': ?_$GangSheetClusterStatusEnumMap[instance.status],
  'search': ?instance.search,
  'sort': ?_$GangSheetClusterSortEnumMap[instance.sort],
  'downloaded': ?_$GangSheetClusterDownloadFilterEnumMap[instance.downloaded],
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
};

const _$GangSheetClusterSortEnumMap = {
  GangSheetClusterSort.production: 'production',
  GangSheetClusterSort.newest: 'newest',
};

const _$GangSheetClusterDownloadFilterEnumMap = {
  GangSheetClusterDownloadFilter.yes: 'yes',
  GangSheetClusterDownloadFilter.no: 'no',
};

RetryGangSheetClusterResult _$RetryGangSheetClusterResultFromJson(
  Map<String, dynamic> json,
) => RetryGangSheetClusterResult(
  clusterId: json['clusterId'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$RetryGangSheetClusterResultToJson(
  RetryGangSheetClusterResult instance,
) => <String, dynamic>{
  'clusterId': instance.clusterId,
  'status': instance.status,
};

GangSheetClusterIntegrity _$GangSheetClusterIntegrityFromJson(
  Map<String, dynamic> json,
) => GangSheetClusterIntegrity(
  expectedItemCount: (json['expectedItemCount'] as num).toInt(),
  itemCount: (json['itemCount'] as num).toInt(),
  manifestError: json['manifestError'] as String?,
  identityMismatchCount: (json['identityMismatchCount'] as num).toInt(),
);

Map<String, dynamic> _$GangSheetClusterIntegrityToJson(
  GangSheetClusterIntegrity instance,
) => <String, dynamic>{
  'expectedItemCount': instance.expectedItemCount,
  'itemCount': instance.itemCount,
  'manifestError': ?instance.manifestError,
  'identityMismatchCount': instance.identityMismatchCount,
};

GangSheetClusterDetail _$GangSheetClusterDetailFromJson(
  Map<String, dynamic> json,
) => GangSheetClusterDetail(
  id: json['id'] as String,
  workshopId: json['workshopId'] as String,
  productionDate: json['productionDate'] as String,
  clusterSequence: (json['clusterSequence'] as num).toInt(),
  status: $enumDecode(
    _$GangSheetClusterStatusEnumMap,
    json['status'],
    unknownValue: GangSheetClusterStatus.unknown,
  ),
  itemCount: (json['itemCount'] as num).toInt(),
  totalSizeBytes: (json['totalSizeBytes'] as num).toInt(),
  firstProductionSequence: (json['firstProductionSequence'] as num?)?.toInt(),
  lastProductionSequence: (json['lastProductionSequence'] as num?)?.toInt(),
  attemptCount: (json['attemptCount'] as num).toInt(),
  progressStage: $enumDecodeNullable(
    _$GangSheetClusterProgressStageEnumMap,
    json['progressStage'],
    unknownValue: GangSheetClusterProgressStage.unknown,
  ),
  progressCompleted: (json['progressCompleted'] as num?)?.toInt(),
  progressTotal: (json['progressTotal'] as num?)?.toInt(),
  nextAttemptAt: json['nextAttemptAt'] as String?,
  lastError: json['lastError'] as String?,
  completedAt: json['completedAt'] as String?,
  outputUrl: json['outputUrl'] as String?,
  outputSizeBytes: (json['outputSizeBytes'] as num?)?.toInt(),
  policySnapshot: json['policySnapshot'] == null
      ? null
      : GangSheetClusterPolicy.fromJson(
          json['policySnapshot'] as Map<String, dynamic>,
        ),
  invalidatedAt: json['invalidatedAt'] as String?,
  invalidatedReason: json['invalidatedReason'] as String?,
  createdAt: json['createdAt'] as String,
  downloadCount: (json['downloadCount'] as num).toInt(),
  lastDownloadedAt: json['lastDownloadedAt'] as String?,
  items: (json['items'] as List<dynamic>)
      .map((e) => GangSheetClusterItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  integrity: json['integrity'] == null
      ? null
      : GangSheetClusterIntegrity.fromJson(
          json['integrity'] as Map<String, dynamic>,
        ),
  downloads: (json['downloads'] as List<dynamic>)
      .map((e) => GangSheetClusterDownload.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GangSheetClusterDetailToJson(
  GangSheetClusterDetail instance,
) => <String, dynamic>{
  'id': instance.id,
  'workshopId': instance.workshopId,
  'productionDate': instance.productionDate,
  'clusterSequence': instance.clusterSequence,
  'status': _$GangSheetClusterStatusEnumMap[instance.status]!,
  'itemCount': instance.itemCount,
  'totalSizeBytes': instance.totalSizeBytes,
  'firstProductionSequence': ?instance.firstProductionSequence,
  'lastProductionSequence': ?instance.lastProductionSequence,
  'attemptCount': instance.attemptCount,
  'progressStage':
      ?_$GangSheetClusterProgressStageEnumMap[instance.progressStage],
  'progressCompleted': ?instance.progressCompleted,
  'progressTotal': ?instance.progressTotal,
  'nextAttemptAt': ?instance.nextAttemptAt,
  'lastError': ?instance.lastError,
  'completedAt': ?instance.completedAt,
  'outputUrl': ?instance.outputUrl,
  'outputSizeBytes': ?instance.outputSizeBytes,
  'policySnapshot': ?instance.policySnapshot?.toJson(),
  'invalidatedAt': ?instance.invalidatedAt,
  'invalidatedReason': ?instance.invalidatedReason,
  'createdAt': instance.createdAt,
  'downloadCount': instance.downloadCount,
  'lastDownloadedAt': ?instance.lastDownloadedAt,
  'items': instance.items.map((e) => e.toJson()).toList(),
  'integrity': ?instance.integrity?.toJson(),
  'downloads': instance.downloads.map((e) => e.toJson()).toList(),
};

RetryGangSheetResult _$RetryGangSheetResultFromJson(
  Map<String, dynamic> json,
) => RetryGangSheetResult(requeued: (json['requeued'] as num).toInt());

Map<String, dynamic> _$RetryGangSheetResultToJson(
  RetryGangSheetResult instance,
) => <String, dynamic>{'requeued': instance.requeued};

WorkshopGangSheetSettings _$WorkshopGangSheetSettingsFromJson(
  Map<String, dynamic> json,
) => WorkshopGangSheetSettings(
  id: json['id'] as String,
  workshopId: json['workshopId'] as String,
  enabled: json['enabled'] as bool,
  enableDtf: json['enableDtf'] as bool,
  enableDtg: json['enableDtg'] as bool,
  footerTemplateCode: $enumDecode(
    _$FooterTemplateCodeEnumMap,
    json['footerTemplateCode'],
    unknownValue: FooterTemplateCode.unknown,
  ),
  barcodeFormat: $enumDecode(
    _$BarcodeFormatEnumMap,
    json['barcodeFormat'],
    unknownValue: BarcodeFormat.unknown,
  ),
  outputFormat: $enumDecode(
    _$OutputFormatEnumMap,
    json['outputFormat'],
    unknownValue: OutputFormat.unknown,
  ),
  outputDpi: (json['outputDpi'] as num).toInt(),
  allowCustomSize: json['allowCustomSize'] as bool,
  autoRotateLandscape: json['autoRotateLandscape'] as bool,
  autoCrop: json['autoCrop'] as bool,
  autoClusterEnabled: json['autoClusterEnabled'] as bool,
  clusterMaxItems: (json['clusterMaxItems'] as num).toInt(),
  clusterMaxTotalBytes: (json['clusterMaxTotalBytes'] as num).toInt(),
  clusterOutputWidthMm: (json['clusterOutputWidthMm'] as num).toDouble(),
  clusterMarginMm: (json['clusterMarginMm'] as num).toDouble(),
  clusterOutputDpi: (json['clusterOutputDpi'] as num).toInt(),
  clusterAutoRotatePortrait: json['clusterAutoRotatePortrait'] as bool,
  clusterResizeToFitWidth: json['clusterResizeToFitWidth'] as bool,
  clusterSingleRow: json['clusterSingleRow'] as bool,
  settingsVersion: (json['settingsVersion'] as num).toInt(),
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  dtgAvailable: json['dtgAvailable'] as bool?,
);

Map<String, dynamic> _$WorkshopGangSheetSettingsToJson(
  WorkshopGangSheetSettings instance,
) => <String, dynamic>{
  'id': instance.id,
  'workshopId': instance.workshopId,
  'enabled': instance.enabled,
  'enableDtf': instance.enableDtf,
  'enableDtg': instance.enableDtg,
  'footerTemplateCode':
      _$FooterTemplateCodeEnumMap[instance.footerTemplateCode]!,
  'barcodeFormat': _$BarcodeFormatEnumMap[instance.barcodeFormat]!,
  'outputFormat': _$OutputFormatEnumMap[instance.outputFormat]!,
  'outputDpi': instance.outputDpi,
  'allowCustomSize': instance.allowCustomSize,
  'autoRotateLandscape': instance.autoRotateLandscape,
  'autoCrop': instance.autoCrop,
  'autoClusterEnabled': instance.autoClusterEnabled,
  'clusterMaxItems': instance.clusterMaxItems,
  'clusterMaxTotalBytes': instance.clusterMaxTotalBytes,
  'clusterOutputWidthMm': instance.clusterOutputWidthMm,
  'clusterMarginMm': instance.clusterMarginMm,
  'clusterOutputDpi': instance.clusterOutputDpi,
  'clusterAutoRotatePortrait': instance.clusterAutoRotatePortrait,
  'clusterResizeToFitWidth': instance.clusterResizeToFitWidth,
  'clusterSingleRow': instance.clusterSingleRow,
  'settingsVersion': instance.settingsVersion,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'dtgAvailable': ?instance.dtgAvailable,
};

const _$FooterTemplateCodeEnumMap = {
  FooterTemplateCode.standard: 'STANDARD',
  FooterTemplateCode.compact: 'COMPACT',
  FooterTemplateCode.traceability: 'TRACEABILITY',
  FooterTemplateCode.unknown: '__unknown__',
};

const _$BarcodeFormatEnumMap = {
  BarcodeFormat.qr: 'QR',
  BarcodeFormat.code128: 'CODE128',
  BarcodeFormat.unknown: '__unknown__',
};

const _$OutputFormatEnumMap = {
  OutputFormat.png: 'PNG',
  OutputFormat.unknown: '__unknown__',
};

Map<String, dynamic> _$WorkshopGangSheetSettingsPatchToJson(
  WorkshopGangSheetSettingsPatch instance,
) => <String, dynamic>{
  'enabled': ?instance.enabled,
  'enableDtf': ?instance.enableDtf,
  'enableDtg': ?instance.enableDtg,
  'footerTemplateCode':
      ?_$FooterTemplateCodeEnumMap[instance.footerTemplateCode],
  'barcodeFormat': ?_$BarcodeFormatEnumMap[instance.barcodeFormat],
  'autoClusterEnabled': ?instance.autoClusterEnabled,
  'allowCustomSize': ?instance.allowCustomSize,
  'autoRotateLandscape': ?instance.autoRotateLandscape,
  'autoCrop': ?instance.autoCrop,
  'clusterMaxItems': ?instance.clusterMaxItems,
  'clusterMaxTotalBytes': ?instance.clusterMaxTotalBytes,
  'clusterOutputWidthMm': ?instance.clusterOutputWidthMm,
  'clusterMarginMm': ?instance.clusterMarginMm,
  'clusterOutputDpi': ?instance.clusterOutputDpi,
  'clusterAutoRotatePortrait': ?instance.clusterAutoRotatePortrait,
  'clusterResizeToFitWidth': ?instance.clusterResizeToFitWidth,
  'clusterSingleRow': ?instance.clusterSingleRow,
};

GangSheetFooterTemplate _$GangSheetFooterTemplateFromJson(
  Map<String, dynamic> json,
) => GangSheetFooterTemplate(
  code: $enumDecode(
    _$FooterTemplateCodeEnumMap,
    json['code'],
    unknownValue: FooterTemplateCode.unknown,
  ),
  name: json['name'] as String,
);

Map<String, dynamic> _$GangSheetFooterTemplateToJson(
  GangSheetFooterTemplate instance,
) => <String, dynamic>{
  'code': _$FooterTemplateCodeEnumMap[instance.code]!,
  'name': instance.name,
};

GangSheetManualRebuildJob _$GangSheetManualRebuildJobFromJson(
  Map<String, dynamic> json,
) => GangSheetManualRebuildJob(
  jobId: json['jobId'] as String,
  jobKind: json['jobKind'] as String,
  orderId: json['orderId'] as String,
  orderItemId: json['orderItemId'] as String,
  designId: json['designId'] as String,
  status: $enumDecode(
    _$GangSheetManualRebuildJobStatusEnumMap,
    json['status'],
    unknownValue: GangSheetManualRebuildJobStatus.unknown,
  ),
  renderFingerprint: json['renderFingerprint'] as String,
  progressStage: json['progressStage'] as String?,
  progressCompleted: (json['progressCompleted'] as num?)?.toInt(),
  progressTotal: (json['progressTotal'] as num?)?.toInt(),
  attemptCount: (json['attemptCount'] as num).toInt(),
  lastError: json['lastError'] as String?,
  publicationStatus: $enumDecode(
    _$GangSheetManualRebuildPublicationStatusEnumMap,
    json['publicationStatus'],
    unknownValue: GangSheetManualRebuildPublicationStatus.unknown,
  ),
  reasonCode: json['reasonCode'] as String?,
  artifactUrl: json['artifactUrl'] as String?,
  artifactSizeBytes: (json['artifactSizeBytes'] as num?)?.toInt(),
  previousArtifactUrl: json['previousArtifactUrl'] as String?,
  currentArtifactUrl: json['currentArtifactUrl'] as String?,
  requestedBy: json['requestedBy'] as String,
  requestedByName: json['requestedByName'] as String?,
  requestReason: json['requestReason'] as String,
  requestKey: json['requestKey'] as String,
  requestedAt: json['requestedAt'] as String,
  renderedAt: json['renderedAt'] as String?,
  publishedAt: json['publishedAt'] as String?,
  completedAt: json['completedAt'] as String?,
);

Map<String, dynamic> _$GangSheetManualRebuildJobToJson(
  GangSheetManualRebuildJob instance,
) => <String, dynamic>{
  'jobId': instance.jobId,
  'jobKind': instance.jobKind,
  'orderId': instance.orderId,
  'orderItemId': instance.orderItemId,
  'designId': instance.designId,
  'status': _$GangSheetManualRebuildJobStatusEnumMap[instance.status]!,
  'renderFingerprint': instance.renderFingerprint,
  'progressStage': ?instance.progressStage,
  'progressCompleted': ?instance.progressCompleted,
  'progressTotal': ?instance.progressTotal,
  'attemptCount': instance.attemptCount,
  'lastError': ?instance.lastError,
  'publicationStatus':
      _$GangSheetManualRebuildPublicationStatusEnumMap[instance
          .publicationStatus]!,
  'reasonCode': ?instance.reasonCode,
  'artifactUrl': ?instance.artifactUrl,
  'artifactSizeBytes': ?instance.artifactSizeBytes,
  'previousArtifactUrl': ?instance.previousArtifactUrl,
  'currentArtifactUrl': ?instance.currentArtifactUrl,
  'requestedBy': instance.requestedBy,
  'requestedByName': ?instance.requestedByName,
  'requestReason': instance.requestReason,
  'requestKey': instance.requestKey,
  'requestedAt': instance.requestedAt,
  'renderedAt': ?instance.renderedAt,
  'publishedAt': ?instance.publishedAt,
  'completedAt': ?instance.completedAt,
};

const _$GangSheetManualRebuildJobStatusEnumMap = {
  GangSheetManualRebuildJobStatus.pending: 'pending',
  GangSheetManualRebuildJobStatus.processing: 'processing',
  GangSheetManualRebuildJobStatus.completed: 'completed',
  GangSheetManualRebuildJobStatus.failed: 'failed',
  GangSheetManualRebuildJobStatus.superseded: 'superseded',
  GangSheetManualRebuildJobStatus.cancelled: 'cancelled',
  GangSheetManualRebuildJobStatus.unknown: '__unknown__',
};

const _$GangSheetManualRebuildPublicationStatusEnumMap = {
  GangSheetManualRebuildPublicationStatus.pending: 'pending',
  GangSheetManualRebuildPublicationStatus.published: 'published',
  GangSheetManualRebuildPublicationStatus.blocked: 'blocked',
  GangSheetManualRebuildPublicationStatus.superseded: 'superseded',
  GangSheetManualRebuildPublicationStatus.unknown: '__unknown__',
};

GangSheetManualRebuildCapability _$GangSheetManualRebuildCapabilityFromJson(
  Map<String, dynamic> json,
) => GangSheetManualRebuildCapability(
  enabled: json['enabled'] as bool,
  eligible: json['eligible'] as bool,
  reasonCode: json['reasonCode'] as String?,
  activeJob: json['activeJob'] == null
      ? null
      : GangSheetManualRebuildJob.fromJson(
          json['activeJob'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$GangSheetManualRebuildCapabilityToJson(
  GangSheetManualRebuildCapability instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'eligible': instance.eligible,
  'reasonCode': ?instance.reasonCode,
  'activeJob': ?instance.activeJob?.toJson(),
};

Map<String, dynamic> _$CreateGangSheetManualRebuildInputToJson(
  CreateGangSheetManualRebuildInput instance,
) => <String, dynamic>{
  'designId': instance.designId,
  'reason': instance.reason,
  'requestKey': instance.requestKey,
};

GangSheetMissingJobRow _$GangSheetMissingJobRowFromJson(
  Map<String, dynamic> json,
) => GangSheetMissingJobRow(
  designId: json['designId'] as String,
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderItemId: json['orderItemId'] as String,
  lineSequence: (json['lineSequence'] as num).toInt(),
  position: json['position'] as String,
  status: $enumDecode(
    _$GangSheetReadinessStatusEnumMap,
    json['status'],
    unknownValue: GangSheetReadinessStatus.unknown,
  ),
);

Map<String, dynamic> _$GangSheetMissingJobRowToJson(
  GangSheetMissingJobRow instance,
) => <String, dynamic>{
  'designId': instance.designId,
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'orderItemId': instance.orderItemId,
  'lineSequence': instance.lineSequence,
  'position': instance.position,
  'status': _$GangSheetReadinessStatusEnumMap[instance.status]!,
};

const _$GangSheetReadinessStatusEnumMap = {
  GangSheetReadinessStatus.notRequired: 'not_required',
  GangSheetReadinessStatus.ready: 'ready',
  GangSheetReadinessStatus.pending: 'pending',
  GangSheetReadinessStatus.processing: 'processing',
  GangSheetReadinessStatus.noJob: 'no_job',
  GangSheetReadinessStatus.failed: 'failed',
  GangSheetReadinessStatus.configError: 'config_error',
  GangSheetReadinessStatus.unknown: '__unknown__',
};

GangSheetMissingJobList _$GangSheetMissingJobListFromJson(
  Map<String, dynamic> json,
) => GangSheetMissingJobList(
  items: (json['items'] as List<dynamic>)
      .map((e) => GangSheetMissingJobRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  limit: (json['limit'] as num).toInt(),
  truncated: json['truncated'] as bool,
);

Map<String, dynamic> _$GangSheetMissingJobListToJson(
  GangSheetMissingJobList instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'limit': instance.limit,
  'truncated': instance.truncated,
};

GangSheetRenderJobRow _$GangSheetRenderJobRowFromJson(
  Map<String, dynamic> json,
) => GangSheetRenderJobRow(
  id: json['id'] as String,
  jobKind: $enumDecode(
    _$GangSheetRenderJobKindEnumMap,
    json['jobKind'],
    unknownValue: GangSheetRenderJobKind.unknown,
  ),
  publicationStatus: $enumDecodeNullable(
    _$GangSheetManualRebuildPublicationStatusEnumMap,
    json['publicationStatus'],
    unknownValue: GangSheetManualRebuildPublicationStatus.unknown,
  ),
  requestedByName: json['requestedByName'] as String?,
  requestReason: json['requestReason'] as String?,
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderItemId: json['orderItemId'] as String,
  designId: json['designId'] as String,
  position: json['position'] as String?,
  technologyCode: json['technologyCode'] as String?,
  lineSequence: (json['lineSequence'] as num).toInt(),
  status: $enumDecode(
    _$GangSheetRenderJobStatusEnumMap,
    json['status'],
    unknownValue: GangSheetRenderJobStatus.unknown,
  ),
  progressStage: $enumDecodeNullable(
    _$GangSheetRenderProgressStageEnumMap,
    json['progressStage'],
    unknownValue: GangSheetRenderProgressStage.unknown,
  ),
  progressCompleted: (json['progressCompleted'] as num?)?.toInt(),
  progressTotal: (json['progressTotal'] as num?)?.toInt(),
  isCurrent: json['isCurrent'] as bool,
  attemptCount: (json['attemptCount'] as num).toInt(),
  nextAttemptAt: json['nextAttemptAt'] as String?,
  startedAt: json['startedAt'] as String?,
  completedAt: json['completedAt'] as String?,
  gangsheetUrl: json['gangsheetUrl'] as String?,
  lastError: json['lastError'] as String?,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$GangSheetRenderJobRowToJson(
  GangSheetRenderJobRow instance,
) => <String, dynamic>{
  'id': instance.id,
  'jobKind': _$GangSheetRenderJobKindEnumMap[instance.jobKind]!,
  'publicationStatus':
      ?_$GangSheetManualRebuildPublicationStatusEnumMap[instance
          .publicationStatus],
  'requestedByName': ?instance.requestedByName,
  'requestReason': ?instance.requestReason,
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'orderItemId': instance.orderItemId,
  'designId': instance.designId,
  'position': ?instance.position,
  'technologyCode': ?instance.technologyCode,
  'lineSequence': instance.lineSequence,
  'status': _$GangSheetRenderJobStatusEnumMap[instance.status]!,
  'progressStage':
      ?_$GangSheetRenderProgressStageEnumMap[instance.progressStage],
  'progressCompleted': ?instance.progressCompleted,
  'progressTotal': ?instance.progressTotal,
  'isCurrent': instance.isCurrent,
  'attemptCount': instance.attemptCount,
  'nextAttemptAt': ?instance.nextAttemptAt,
  'startedAt': ?instance.startedAt,
  'completedAt': ?instance.completedAt,
  'gangsheetUrl': ?instance.gangsheetUrl,
  'lastError': ?instance.lastError,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

const _$GangSheetRenderJobKindEnumMap = {
  GangSheetRenderJobKind.auto: 'auto',
  GangSheetRenderJobKind.manual: 'manual',
  GangSheetRenderJobKind.redesign: 'redesign',
  GangSheetRenderJobKind.unknown: '__unknown__',
};

const _$GangSheetRenderJobStatusEnumMap = {
  GangSheetRenderJobStatus.pending: 'pending',
  GangSheetRenderJobStatus.processing: 'processing',
  GangSheetRenderJobStatus.completed: 'completed',
  GangSheetRenderJobStatus.failed: 'failed',
  GangSheetRenderJobStatus.superseded: 'superseded',
  GangSheetRenderJobStatus.cancelled: 'cancelled',
  GangSheetRenderJobStatus.unknown: '__unknown__',
};

const _$GangSheetRenderProgressStageEnumMap = {
  GangSheetRenderProgressStage.downloadingDesign: 'downloading_design',
  GangSheetRenderProgressStage.downloadingMockup: 'downloading_mockup',
  GangSheetRenderProgressStage.processingImage: 'processing_image',
  GangSheetRenderProgressStage.renderingFooter: 'rendering_footer',
  GangSheetRenderProgressStage.composingPng: 'composing_png',
  GangSheetRenderProgressStage.uploading: 'uploading',
  GangSheetRenderProgressStage.unknown: '__unknown__',
};

const _$GangSheetConfigSourceEnumMap = {
  GangSheetConfigSource.legacy: 'legacy',
  GangSheetConfigSource.recommended: 'recommended',
  GangSheetConfigSource.custom: 'custom',
  GangSheetConfigSource.unknown: '__unknown__',
};
