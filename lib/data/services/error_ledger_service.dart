// Port từ app/services/error-ledger.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/error_ledger.dart';
import '../models/error_ledger_service_types.dart';
import '../models/schemas/error_ledger_schema.dart';

/// Màn Xử Lý Lỗi (`Production.ErrorReview`): sổ lỗi chung, xác nhận / miễn, đền bù tháng.
class ErrorLedgerService {
  const ErrorLedgerService(this._api);

  final ApiClient _api;

  /// Sổ lỗi theo bộ lọc, kèm số lỗi chờ xác nhận.
  Future<ErrorLedgerList> list(ErrorLedgerParams params) {
    return _api.get(
      '/errors',
      query: params.toJson(),
      decode: (json) => Decoders.object(json, ErrorLedgerList.fromJson),
    );
  }

  /// Nhân viên của xưởng — chọn người chịu.
  Future<List<ErrorPerson>> getPeople() {
    return _api.get(
      '/errors/people',
      decode: (json) => Decoders.list(json, ErrorPerson.fromJson),
    );
  }

  /// Xác nhận hoặc miễn một lỗi. 409 `compensation_period_closed` khi tháng của lỗi đã chốt
  /// đền bù.
  Future<void> review(String reportId, ErrorReviewInput payload) {
    return _api.post<void>('/errors/$reportId/review', body: payload.toJson());
  }

  /// Kỳ đền bù của tháng [period] (`YYYY-MM`).
  Future<ErrorCompensation> getCompensation(String period) {
    return _api.get(
      '/errors/compensation',
      query: {'period': period},
      decode: (json) => Decoders.object(json, ErrorCompensation.fromJson),
    );
  }

  /// Chốt kỳ đền bù [period] (`YYYY-MM`).
  /// 422 `period_not_ended` · `period_has_open_errors`; 409 `period_already_closed`.
  Future<ErrorCompensation> closeCompensation(String period) {
    return _api.post(
      '/errors/compensation/close',
      body: {'period': period},
      decode: (json) => Decoders.object(json, ErrorCompensation.fromJson),
    );
  }

  /// Đặt định mức lỗi công ty hỗ trợ, % (0–100) trên tổng tiền xuất kho sản xuất của tháng.
  Future<SetAllowanceRateResult> setAllowanceRate(double allowanceRate) {
    return _api.patch(
      '/errors/compensation/allowance',
      body: {'allowanceRate': allowanceRate},
      decode: (json) => Decoders.object(json, SetAllowanceRateResult.fromJson),
    );
  }
}
