// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_service_types.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadedFile _$UploadedFileFromJson(Map<String, dynamic> json) => UploadedFile(
  key: json['key'] as String,
  url: json['url'] as String,
  thumbUrl: json['thumbUrl'] as String?,
  name: json['name'] as String?,
  type: json['type'] as String?,
  size: (json['size'] as num).toInt(),
);

Map<String, dynamic> _$UploadedFileToJson(UploadedFile instance) =>
    <String, dynamic>{
      'key': instance.key,
      'url': instance.url,
      'thumbUrl': ?instance.thumbUrl,
      'name': ?instance.name,
      'type': ?instance.type,
      'size': instance.size,
    };

UploadFilesResult _$UploadFilesResultFromJson(Map<String, dynamic> json) =>
    UploadFilesResult(
      files: (json['files'] as List<dynamic>)
          .map((e) => UploadedFile.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UploadFilesResultToJson(UploadFilesResult instance) =>
    <String, dynamic>{'files': instance.files.map((e) => e.toJson()).toList()};

RemoveImageResult _$RemoveImageResultFromJson(Map<String, dynamic> json) =>
    RemoveImageResult(
      key: json['key'] as String,
      deleted: json['deleted'] as bool,
    );

Map<String, dynamic> _$RemoveImageResultToJson(RemoveImageResult instance) =>
    <String, dynamic>{'key': instance.key, 'deleted': instance.deleted};

const _$UploadFolderEnumMap = {
  UploadFolder.products: 'products',
  UploadFolder.materials: 'materials',
  UploadFolder.designs: 'designs',
  UploadFolder.misc: 'misc',
};
