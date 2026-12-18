// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_service_types.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordLabelPrintsResult _$RecordLabelPrintsResultFromJson(
  Map<String, dynamic> json,
) => RecordLabelPrintsResult(recorded: (json['recorded'] as num).toInt());

Map<String, dynamic> _$RecordLabelPrintsResultToJson(
  RecordLabelPrintsResult instance,
) => <String, dynamic>{'recorded': instance.recorded};

ResolveUnitLabelResult _$ResolveUnitLabelResultFromJson(
  Map<String, dynamic> json,
) => ResolveUnitLabelResult(
  context: UnitLabelContext.fromJson(json['context'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ResolveUnitLabelResultToJson(
  ResolveUnitLabelResult instance,
) => <String, dynamic>{'context': instance.context.toJson()};
