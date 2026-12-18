// Port từ app/services/design.service.ts.
//
// Tệp **không** đi qua API này: client tải thẳng lên S3 rồi gửi đường dẫn về. Ngoại lệ duy
// nhất là `parseStitch` / `parseEmbroideryFile` — nhận nội dung tệp nhưng chỉ để đọc con số
// rồi bỏ, không lưu gì.

import 'package:dio/dio.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/design.dart';
import '../models/design_service_types.dart';

class DesignService {
  const DesignService(this._api);

  final ApiClient _api;

  /// File thiết kế của một dòng đơn theo quyền `Design.View`, sắp theo vùng sản xuất rồi loại
  /// ảnh.
  Future<List<DesignFile>> getByOrderItem(String orderItemId) {
    return _api.get(
      '/order-items/$orderItemId/designs',
      decode: (json) => Decoders.list(json, DesignFile.fromJson),
    );
  }

  /// Một file thiết kế theo quyền `Design.View` — cùng shape với phần tử của
  /// [getByOrderItem], dùng khi chỉ cầm `designId`.
  Future<DesignFile> getById(String orderItemId, String designId) {
    return _api.get(
      '/order-items/$orderItemId/designs/$designId',
      decode: (json) => Decoders.object(json, DesignFile.fromJson),
    );
  }

  /// Gắn thêm một file theo quyền `Design.Manage`. Số gửi kèm ở đây được ghi nhận là **nhập
  /// tay** vì đường này không đọc tệp.
  /// 400 `design_url_required` · 422 `stitch_on_non_embroidery` · 404 `order_item_not_found` ·
  /// 409 `position_locked_after_production` (gắn cho một **vùng mới** khi dòng đơn đã có
  /// chiếc qua sản xuất — gắn thêm vào vùng đã có thì vẫn được).
  Future<DesignFile> create(String orderItemId, CreateDesignInput payload) {
    return _api.post(
      '/order-items/$orderItemId/designs',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, DesignFile.fromJson),
    );
  }

  /// Đọc số mũi/số màu từ tệp theo quyền `Design.Manage` — `multipart/form-data`, trần 32MB
  /// ([designParseMaxBytes]).
  ///
  /// Trả **200 kể cả khi không đọc được số nào**: phải nhìn cờ `applied`, đừng nhìn mã HTTP.
  /// `applied = false` rơi về đường gõ tay.
  /// 400 `design_file_required` · `design_file_empty` · `design_file_too_large` ·
  /// 404 `design_not_found`.
  Future<ParseStitchResult> parseStitch(
    String orderItemId,
    String designId,
    MultipartFile file,
  ) {
    final form = FormData.fromMap({'file': file});
    return _api.post(
      '/order-items/$orderItemId/designs/$designId/parse',
      body: form,
      decode: (json) => Decoders.object(json, ParseStitchResult.fromJson),
    );
  }

  /// Đọc số mũi/số màu từ tệp thêu chưa gắn vào đơn (form tạo đơn) theo quyền `Order.Create`.
  /// Không lưu gì; `stitchCount = null` là không đọc được, xem `note`.
  Future<ParsedEmbroideryFile> parseEmbroideryFile(MultipartFile file) {
    final form = FormData.fromMap({'file': file});
    return _api.post(
      '/designs/parse-embroidery',
      body: form,
      decode: (json) => Decoders.object(json, ParsedEmbroideryFile.fromJson),
    );
  }

  /// Gõ tay số mũi/số màu theo quyền `Design.Manage`. Số nhập ở đây **thắng mọi lần đọc máy
  /// về sau**; mỗi lần ghi đẻ ra một dòng nhật ký mang cả số trước lẫn số sau, vì con số này
  /// quyết định tiền.
  Future<DesignFile> setStitchCount(
    String orderItemId,
    String designId,
    SetStitchCountInput payload,
  ) {
    return _api.put(
      '/order-items/$orderItemId/designs/$designId/stitch-count',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, DesignFile.fromJson),
    );
  }

  /// Ảnh chụp tham khảo của file design, không ảnh hưởng file máy / GangSheet. [url] `null`
  /// là gỡ ảnh.
  Future<DesignFile> setOperatorPreview(
    String orderItemId,
    String designId,
    String? url,
  ) {
    return _api.put(
      '/order-items/$orderItemId/designs/$designId/operator-preview',
      body: {'url': url},
      decode: (json) => Decoders.object(json, DesignFile.fromJson),
    );
  }

  /// Xoá mềm theo quyền `Design.Manage`. Số mũi của các file còn lại không bị đụng.
  ///
  /// 409 `design_locked_after_processing` khi dòng đơn đã ở `processing` /
  /// `waiting_for_ship` / `shipped` — nhưng FE khoá sớm hơn, từ lúc chốt dòng.
  ///
  /// ⚠️ **Đổi tệp thêu của một vùng thì gắn mới trước, gỡ cũ sau.** Gỡ trước rồi gắn lại là
  /// hệ thống thấy đây là "thêm một vùng mới" và trả 409.
  Future<void> remove(String orderItemId, String designId) {
    return _api.delete<void>('/order-items/$orderItemId/designs/$designId');
  }

  /// Endpoint cũ (bulk theo dòng đơn), chỉ giữ cho client cũ. UI mới dùng
  /// [setDesignOversize].
  /// 409 `gangsheet_cluster_processing` / `gangsheet_cluster_completed` /
  /// `design_locked_after_*`.
  Future<SetOversizeResult> setOversize(
    String orderItemId,
    bool isPrintOversize,
  ) {
    return _api.post(
      '/order-items/$orderItemId/oversize',
      body: {'isPrintOversize': isPrintOversize},
      decode: (json) => Decoders.object(json, SetOversizeResult.fromJson),
    );
  }

  Future<SetDesignOversizeResult> setDesignOversize(
    String orderItemId,
    String designId,
    bool isPrintOversize,
  ) {
    return _api.post(
      '/order-items/$orderItemId/designs/$designId/oversize',
      body: {'isPrintOversize': isPrintOversize},
      decode: (json) => Decoders.object(json, SetDesignOversizeResult.fromJson),
    );
  }
}
