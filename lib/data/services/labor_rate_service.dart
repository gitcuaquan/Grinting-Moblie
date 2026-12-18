// Port từ app/services/labor-rate.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/labor_rate.dart';
import '../models/labor_rate_service_types.dart';
import '../models/schemas/labor_rate_schema.dart';

/// Đơn giá quy giờ ra tiền cho giá vốn thực tế.
///
/// Hai loại gắn hai đối tượng khác nhau: **giờ máy** theo công nghệ, **giờ công** theo
/// **tài khoản nhân viên**. Xem cần quyền `LaborRate.View`, đặt giá cần `LaborRate.Approve`.
///
/// Đặt giá mới không sửa đè bản cũ — bản đang chạy tự đóng lại, để giá vốn đã chốt vẫn tra
/// được bằng đơn giá lúc đó.
class LaborRateService {
  const LaborRateService(this._api);

  final ApiClient _api;

  /// Đơn giá giờ máy, quyền `LaborRate.View`. Bản có `technologyId` null là đơn giá mặc định
  /// của xưởng.
  Future<List<MachineRate>> getMachineRates([MachineRateParams? params]) {
    return _api.get(
      '/labor-rates/machine',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, MachineRate.fromJson),
    );
  }

  /// Đặt đơn giá giờ máy mới, quyền `LaborRate.Approve`. Bỏ trống `technologyId` là đặt đơn
  /// giá mặc định của xưởng.
  Future<MachineRate> setMachineRate(MachineRateInput payload) {
    return _api.post(
      '/labor-rates/machine',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, MachineRate.fromJson),
    );
  }

  /// Đơn giá giờ công theo tài khoản, quyền `LaborRate.View`.
  Future<PaginatedData<UserLaborRateSummary>> getUserRates([
    UserLaborRateParams? params,
  ]) {
    return _api.get(
      '/labor-rates/users',
      query: params?.toJson(),
      decode: (json) =>
          PaginatedData.fromJson(json, UserLaborRateSummary.fromJson),
    );
  }

  /// Tải lịch sử của đúng một đối tượng. Nhánh kết quả theo `params.kind`.
  Future<LaborRateHistory> getHistory(LaborRateHistoryParams params) {
    return _api.get(
      '/labor-rates/history',
      query: params.toJson(),
      decode: (json) => switch (params.kind) {
        LaborRateHistoryKind.machine => MachineRateHistory(
          Decoders.list(json, MachineRate.fromJson),
        ),
        LaborRateHistoryKind.user => UserLaborRateHistory(
          Decoders.list(json, UserLaborRate.fromJson),
        ),
      },
    );
  }

  /// Đặt đơn giá giờ công cho một tài khoản, quyền `LaborRate.Approve`.
  Future<UserLaborRate> setUserRate(String userId, UserLaborRateInput payload) {
    return _api.put(
      '/users/$userId/labor-rate',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, UserLaborRate.fromJson),
    );
  }

  /// Người đã có giờ làm nhưng chưa khai đơn giá, quyền `LaborRate.View` — giờ của họ đang rơi
  /// khỏi giá vốn thực, nên đây là hàng đợi việc chứ không phải báo cáo.
  Future<LaborRateGapPage> getGaps([LaborRateGapParams? params]) {
    return _api.get(
      '/labor-rates/gaps',
      query: params?.toJson(),
      decode: (json) => Decoders.object(json, LaborRateGapPage.fromJson),
    );
  }
}
