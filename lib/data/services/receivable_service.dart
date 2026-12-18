// Port từ app/services/receivable.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/receivable.dart';
import '../models/receivable_service_types.dart';
import '../models/schemas/receivable_schema.dart';

/// Công nợ khách (`Receivable.Manage`): bảng công nợ, sổ giao dịch từng khách, kế toán ghi tay.
class ReceivableService {
  const ReceivableService(this._api);

  final ApiClient _api;

  Future<ReceivableList> list(ReceivableListParams params) {
    return _api.get(
      '/receivables',
      query: params.toJson(),
      decode: (json) => Decoders.object(json, ReceivableList.fromJson),
    );
  }

  Future<ReceivableStatement> getStatement(
    String sellerId,
    ReceivableEntryParams params,
  ) {
    return _api.get(
      '/receivables/$sellerId/entries',
      query: params.toJson(),
      decode: (json) => Decoders.object(json, ReceivableStatement.fromJson),
    );
  }

  /// 409 `opening_balance_exists` khi khách đã có số dư đầu kỳ ở xưởng.
  Future<AddEntryResult> addEntry(
    String sellerId,
    ReceivableEntryInput payload,
  ) {
    return _api.post(
      '/receivables/$sellerId/entries',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, AddEntryResult.fromJson),
    );
  }
}
