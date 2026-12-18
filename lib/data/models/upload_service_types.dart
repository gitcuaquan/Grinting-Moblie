// Type khai báo ngay trong app/services/upload.service.ts.

import 'package:json_annotation/json_annotation.dart';

part 'upload_service_types.g.dart';

/// Khớp danh sách thư mục server chấp nhận (server/utils/s3.ts). Chỉ dùng khi gửi lên (field
/// `folder` của form), nên mang sẵn giá trị chuỗi ở [value].
@JsonEnum(alwaysCreate: true, valueField: 'value')
enum UploadFolder {
  products('products'),
  materials('materials'),
  designs('designs'),
  misc('misc');

  const UploadFolder(this.value);

  final String value;
}

@JsonSerializable()
class UploadedFile {
  const UploadedFile({
    required this.key,
    required this.url,
    this.thumbUrl,
    this.name,
    this.type,
    required this.size,
  });

  factory UploadedFile.fromJson(Map<String, dynamic> json) =>
      _$UploadedFileFromJson(json);

  final String key;
  final String url;

  /// Ảnh nhỏ (thư mục `designs`) — `null` khi không phải ảnh hoặc tạo hỏng.
  final String? thumbUrl;
  final String? name;
  final String? type;

  /// Byte.
  final int size;

  Map<String, dynamic> toJson() => _$UploadedFileToJson(this);
}

/// Kết quả `uploadFiles`.
@JsonSerializable()
class UploadFilesResult {
  const UploadFilesResult({required this.files});

  factory UploadFilesResult.fromJson(Map<String, dynamic> json) =>
      _$UploadFilesResultFromJson(json);

  final List<UploadedFile> files;

  Map<String, dynamic> toJson() => _$UploadFilesResultToJson(this);
}

/// Kết quả `removeImage`.
@JsonSerializable()
class RemoveImageResult {
  const RemoveImageResult({required this.key, required this.deleted});

  factory RemoveImageResult.fromJson(Map<String, dynamic> json) =>
      _$RemoveImageResultFromJson(json);

  final String key;
  final bool deleted;

  Map<String, dynamic> toJson() => _$RemoveImageResultToJson(this);
}
