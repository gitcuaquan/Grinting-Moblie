// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'design_service_types.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetOversizeResult _$SetOversizeResultFromJson(Map<String, dynamic> json) =>
    SetOversizeResult(
      orderItemId: json['orderItemId'] as String,
      isPrintOversize: json['isPrintOversize'] as bool,
      changedDesignCount: (json['changedDesignCount'] as num).toInt(),
    );

Map<String, dynamic> _$SetOversizeResultToJson(SetOversizeResult instance) =>
    <String, dynamic>{
      'orderItemId': instance.orderItemId,
      'isPrintOversize': instance.isPrintOversize,
      'changedDesignCount': instance.changedDesignCount,
    };

SetDesignOversizeResult _$SetDesignOversizeResultFromJson(
  Map<String, dynamic> json,
) => SetDesignOversizeResult(
  designId: json['designId'] as String,
  isPrintOversize: json['isPrintOversize'] as bool,
  changed: json['changed'] as bool,
);

Map<String, dynamic> _$SetDesignOversizeResultToJson(
  SetDesignOversizeResult instance,
) => <String, dynamic>{
  'designId': instance.designId,
  'isPrintOversize': instance.isPrintOversize,
  'changed': instance.changed,
};
