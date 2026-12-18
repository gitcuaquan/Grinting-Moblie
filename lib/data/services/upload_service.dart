// Port từ app/services/upload.service.ts.

import 'package:dio/dio.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/upload_service_types.dart';

/// Gọi route upload của chính server Nuxt ([ApiTarget.local]), không phải `/api/v1` — ảnh đi
/// thẳng lên S3, BE chỉ nhận URL đã có. Response không bọc envelope.
class UploadService {
  const UploadService(this._api);

  final ApiClient _api;

  /// Tải 1 hoặc nhiều tệp lên S3. Tối đa 20 tệp mỗi lần, [folder] phải nằm trong danh sách cho
  /// phép của server.
  ///
  /// Ảnh: `jpeg/png/webp/gif/avif`, trần 5MB. Riêng `folder: designs` nhận thêm **file thêu**
  /// `.dst` `.pes` `.emb` với trần 32MB — server khớp theo tên file chứ không theo content-type,
  /// nên [MultipartFile] phải có `filename` đúng đuôi.
  Future<UploadFilesResult> uploadFiles(
    List<MultipartFile> files, [
    UploadFolder folder = UploadFolder.misc,
  ]) {
    final form = FormData()..fields.add(MapEntry('folder', folder.value));
    for (final file in files) {
      form.files.add(MapEntry('file', file));
    }
    return _api.post(
      '/uploads',
      body: form,
      target: ApiTarget.local,
      decode: (json) => Decoders.object(json, UploadFilesResult.fromJson),
    );
  }

  /// Xoá ảnh khỏi S3 theo URL đang lưu (hoặc key). Idempotent — xoá ảnh không còn tồn tại vẫn
  /// trả về thành công.
  Future<RemoveImageResult> removeImage(String urlOrKey) {
    return _api.delete(
      '/uploads',
      body: urlOrKey.startsWith('http') ? {'url': urlOrKey} : {'key': urlOrKey},
      target: ApiTarget.local,
      decode: (json) => Decoders.object(json, RemoveImageResult.fromJson),
    );
  }
}
