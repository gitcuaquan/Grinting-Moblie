// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'label.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExtractedLabel _$ExtractedLabelFromJson(Map<String, dynamic> json) =>
    ExtractedLabel(
      trackingNumber: json['trackingNumber'] as String?,
      carrierCode: json['carrierCode'] as String?,
      serviceName: json['serviceName'] as String?,
    );

Map<String, dynamic> _$ExtractedLabelToJson(ExtractedLabel instance) =>
    <String, dynamic>{
      'trackingNumber': ?instance.trackingNumber,
      'carrierCode': ?instance.carrierCode,
      'serviceName': ?instance.serviceName,
    };

LabelExtraction _$LabelExtractionFromJson(Map<String, dynamic> json) =>
    LabelExtraction(
      labels: (json['labels'] as List<dynamic>)
          .map((e) => ExtractedLabel.fromJson(e as Map<String, dynamic>))
          .toList(),
      warnings: (json['warnings'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      pageCount: (json['pageCount'] as num).toInt(),
    );

Map<String, dynamic> _$LabelExtractionToJson(LabelExtraction instance) =>
    <String, dynamic>{
      'labels': instance.labels.map((e) => e.toJson()).toList(),
      'warnings': instance.warnings,
      'pageCount': instance.pageCount,
    };
