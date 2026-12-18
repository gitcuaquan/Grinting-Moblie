// Port từ app/services/employee-card.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/employee_card.dart';
import '../models/schemas/employee_card_schema.dart';

class EmployeeCardService {
  const EmployeeCardService(this._api);

  final ApiClient _api;

  /// Danh sách thẻ của xưởng đang làm việc theo quyền `EmployeeCard.View`.
  Future<List<EmployeeCard>> getList([EmployeeCardSearchParams? params]) {
    return _api.get(
      '/employee-cards',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, EmployeeCard.fromJson),
    );
  }

  /// Một thẻ theo quyền `EmployeeCard.View` — cùng shape với phần tử của [getList].
  Future<EmployeeCard> getById(String cardId) {
    return _api.get(
      '/employee-cards/$cardId',
      decode: (json) => Decoders.object(json, EmployeeCard.fromJson),
    );
  }

  /// Cấp thẻ mới cho nhân viên tại xưởng đang làm việc theo quyền `EmployeeCard.Manage`.
  Future<EmployeeCard> issue(IssueEmployeeCardInput payload) {
    return _api.post(
      '/employee-cards',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, EmployeeCard.fromJson),
    );
  }

  /// Toàn bộ thẻ của một nhân viên, kể cả thẻ đã vô hiệu — lịch sử cấp lại phải tra được (USR-49).
  Future<List<EmployeeCard>> getByUserId(String userId) {
    return _api.get(
      '/users/$userId/employee-cards',
      decode: (json) => Decoders.list(json, EmployeeCard.fromJson),
    );
  }

  /// Vô hiệu một thẻ theo quyền `EmployeeCard.Manage`. Mã thẻ chết vĩnh viễn, không gán lại cho
  /// ai (USR-50).
  Future<EmployeeCard> revoke(String cardId, RevokeEmployeeCardInput payload) {
    return _api.post(
      '/employee-cards/$cardId/revoke',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, EmployeeCard.fromJson),
    );
  }

  /// Cấp lại thẻ khi mất: vô hiệu thẻ cũ ngay rồi cấp thẻ mới với mã mới (USR-49).
  Future<EmployeeCard> reissue(
    String cardId,
    ReissueEmployeeCardInput payload,
  ) {
    return _api.post(
      '/employee-cards/$cardId/reissue',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, EmployeeCard.fromJson),
    );
  }

  /// Quét thẻ tại trạm xưởng để nhận diện nhân viên trước khi mở phiên máy (USR-22, PRO-03).
  Future<EmployeeCardScanResult> scan(ScanEmployeeCardInput payload) {
    return _api.post(
      '/employee-cards/scan',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, EmployeeCardScanResult.fromJson),
    );
  }
}
