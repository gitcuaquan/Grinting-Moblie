// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'design.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DesignFile _$DesignFileFromJson(Map<String, dynamic> json) => DesignFile(
  id: json['id'] as String,
  orderItemId: json['orderItemId'] as String,
  designType: $enumDecode(
    _$DesignTypeEnumMap,
    json['designType'],
    unknownValue: DesignType.unknown,
  ),
  printPosition: json['printPosition'] as String,
  url: json['url'] as String,
  thumbUrl: json['thumbUrl'] as String?,
  operatorPreviewUrl: json['operatorPreviewUrl'] as String?,
  fileExt: json['fileExt'] as String?,
  stitchCount: (json['stitchCount'] as num?)?.toInt(),
  colorCount: (json['colorCount'] as num?)?.toInt(),
  stitchSource: $enumDecodeNullable(
    _$StitchSourceEnumMap,
    json['stitchSource'],
    unknownValue: StitchSource.unknown,
  ),
  note: json['note'] as String?,
  isPrintOversize: json['isPrintOversize'] as bool,
  isRedesignManual: json['isRedesignManual'] as bool,
  isRedesignSpecial: json['isRedesignSpecial'] as bool,
  isRedesignCustomSize: json['isRedesignCustomSize'] as bool,
  gangsheetWidthIn: (json['gangsheetWidthIn'] as num?)?.toDouble(),
  gangsheetHeightIn: (json['gangsheetHeightIn'] as num?)?.toDouble(),
  gangsheetUrl: json['gangsheetUrl'] as String?,
  gangsheetPrintUrl: json['gangsheetPrintUrl'] as String?,
  gangsheetSizeBytes: (json['gangsheetSizeBytes'] as num?)?.toInt(),
  gangsheetGeneratedAt: json['gangsheetGeneratedAt'] as String?,
  gangsheetRenderStatus: $enumDecodeNullable(
    _$GangSheetReadinessStatusEnumMap,
    json['gangsheetRenderStatus'],
    unknownValue: GangSheetReadinessStatus.unknown,
  ),
  gangsheetRenderError: json['gangsheetRenderError'] as String?,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$DesignFileToJson(DesignFile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderItemId': instance.orderItemId,
      'designType': _$DesignTypeEnumMap[instance.designType]!,
      'printPosition': instance.printPosition,
      'url': instance.url,
      'thumbUrl': ?instance.thumbUrl,
      'operatorPreviewUrl': ?instance.operatorPreviewUrl,
      'fileExt': ?instance.fileExt,
      'stitchCount': ?instance.stitchCount,
      'colorCount': ?instance.colorCount,
      'stitchSource': ?_$StitchSourceEnumMap[instance.stitchSource],
      'note': ?instance.note,
      'isPrintOversize': instance.isPrintOversize,
      'isRedesignManual': instance.isRedesignManual,
      'isRedesignSpecial': instance.isRedesignSpecial,
      'isRedesignCustomSize': instance.isRedesignCustomSize,
      'gangsheetWidthIn': ?instance.gangsheetWidthIn,
      'gangsheetHeightIn': ?instance.gangsheetHeightIn,
      'gangsheetUrl': ?instance.gangsheetUrl,
      'gangsheetPrintUrl': ?instance.gangsheetPrintUrl,
      'gangsheetSizeBytes': ?instance.gangsheetSizeBytes,
      'gangsheetGeneratedAt': ?instance.gangsheetGeneratedAt,
      'gangsheetRenderStatus':
          ?_$GangSheetReadinessStatusEnumMap[instance.gangsheetRenderStatus],
      'gangsheetRenderError': ?instance.gangsheetRenderError,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

const _$DesignTypeEnumMap = {
  DesignType.mockup: 'mockup',
  DesignType.design: 'design',
  DesignType.embroidery: 'embroidery',
  DesignType.unknown: '__unknown__',
};

const _$StitchSourceEnumMap = {
  StitchSource.parsed: 'parsed',
  StitchSource.manual: 'manual',
  StitchSource.unknown: '__unknown__',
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

Map<String, dynamic> _$CreateDesignInputToJson(CreateDesignInput instance) =>
    <String, dynamic>{
      'designType': _$DesignTypeEnumMap[instance.designType]!,
      'printPosition': instance.printPosition,
      'url': instance.url,
      'thumbUrl': ?instance.thumbUrl,
      'fileExt': ?instance.fileExt,
      'stitchCount': ?instance.stitchCount,
      'colorCount': ?instance.colorCount,
      'note': ?instance.note,
      'isPrintOversize': ?instance.isPrintOversize,
      'isRedesignManual': ?instance.isRedesignManual,
      'isRedesignSpecial': ?instance.isRedesignSpecial,
      'isRedesignCustomSize': ?instance.isRedesignCustomSize,
      'gangsheetWidthIn': ?instance.gangsheetWidthIn,
      'gangsheetHeightIn': ?instance.gangsheetHeightIn,
    };

ParseStitchResult _$ParseStitchResultFromJson(Map<String, dynamic> json) =>
    ParseStitchResult(
      format: $enumDecode(
        _$EmbroideryFormatEnumMap,
        json['format'],
        unknownValue: EmbroideryFormat.unknown,
      ),
      stitchCount: (json['stitchCount'] as num?)?.toInt(),
      colorCount: (json['colorCount'] as num?)?.toInt(),
      applied: json['applied'] as bool,
      design: json['design'] == null
          ? null
          : DesignFile.fromJson(json['design'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ParseStitchResultToJson(ParseStitchResult instance) =>
    <String, dynamic>{
      'format': _$EmbroideryFormatEnumMap[instance.format]!,
      'stitchCount': ?instance.stitchCount,
      'colorCount': ?instance.colorCount,
      'applied': instance.applied,
      'design': ?instance.design?.toJson(),
    };

const _$EmbroideryFormatEnumMap = {
  EmbroideryFormat.dst: 'Dst',
  EmbroideryFormat.pes: 'Pes',
  EmbroideryFormat.emb: 'Emb',
  EmbroideryFormat.unknownFormat: 'Unknown',
  EmbroideryFormat.unknown: '__unknown__',
};

ParsedEmbroideryFile _$ParsedEmbroideryFileFromJson(
  Map<String, dynamic> json,
) => ParsedEmbroideryFile(
  format: $enumDecode(
    _$EmbroideryFormatEnumMap,
    json['format'],
    unknownValue: EmbroideryFormat.unknown,
  ),
  stitchCount: (json['stitchCount'] as num?)?.toInt(),
  colorCount: (json['colorCount'] as num?)?.toInt(),
  note: json['note'] as String?,
);

Map<String, dynamic> _$ParsedEmbroideryFileToJson(
  ParsedEmbroideryFile instance,
) => <String, dynamic>{
  'format': _$EmbroideryFormatEnumMap[instance.format]!,
  'stitchCount': ?instance.stitchCount,
  'colorCount': ?instance.colorCount,
  'note': ?instance.note,
};

Map<String, dynamic> _$SetStitchCountInputToJson(
  SetStitchCountInput instance,
) => <String, dynamic>{
  'stitchCount': instance.stitchCount,
  'colorCount': instance.colorCount,
  'confirmOutOfNorm': ?instance.confirmOutOfNorm,
};

StitchGap _$StitchGapFromJson(Map<String, dynamic> json) => StitchGap(
  designId: json['designId'] as String,
  orderItemId: json['orderItemId'] as String,
  printPosition: json['printPosition'] as String,
  fileExt: json['fileExt'] as String?,
  stitchCount: (json['stitchCount'] as num?)?.toInt(),
  colorCount: (json['colorCount'] as num?)?.toInt(),
);

Map<String, dynamic> _$StitchGapToJson(StitchGap instance) => <String, dynamic>{
  'designId': instance.designId,
  'orderItemId': instance.orderItemId,
  'printPosition': instance.printPosition,
  'fileExt': ?instance.fileExt,
  'stitchCount': ?instance.stitchCount,
  'colorCount': ?instance.colorCount,
};
