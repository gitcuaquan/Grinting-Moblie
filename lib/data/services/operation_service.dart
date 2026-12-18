// Port từ app/services/operation.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/operation.dart';
import '../models/operation_service_types.dart';
import '../models/schemas/operation_schema.dart';

class OperationService {
  const OperationService(this._api);

  final ApiClient _api;

  /// Danh mục Công đoạn, theo quyền `Operation.View`. Lọc theo công nghệ/loại/từ khoá.
  Future<List<Operation>> search([OperationSearchParams? params]) {
    return _api.get(
      '/operations',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, Operation.fromJson),
    );
  }

  /// Tạo công đoạn theo quyền `Operation.Manage`.
  Future<Operation> create(CreateOperationInput payload) {
    return _api.post(
      '/operations',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Operation.fromJson),
    );
  }

  Future<Operation> update(String operationId, UpdateOperationInput payload) {
    return _api.put(
      '/operations/$operationId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Operation.fromJson),
    );
  }

  Future<void> remove(String operationId) {
    return _api.delete<void>('/operations/$operationId');
  }
}
