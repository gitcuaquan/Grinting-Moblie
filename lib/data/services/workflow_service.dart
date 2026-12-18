// Port từ app/services/workflow.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/schemas/workflow_schema.dart';
import '../models/workflow.dart';

class WorkflowService {
  const WorkflowService(this._api);

  final ApiClient _api;

  Future<List<Workflow>> search({String? technologyId, bool? includeInactive}) {
    return _api.get(
      '/workflows',
      query: {'technologyId': technologyId, 'includeInactive': includeInactive},
      decode: (json) => Decoders.list(json, Workflow.fromJson),
    );
  }

  Future<Workflow> getById(String workflowId) {
    return _api.get(
      '/workflows/$workflowId',
      decode: (json) => Decoders.object(json, Workflow.fromJson),
    );
  }

  Future<List<WorkshopWorkflow>> getWorkshopWorkflows(
    String workshopId, [
    String? technologyId,
  ]) {
    return _api.get(
      '/workshops/$workshopId/workflows',
      query: (technologyId != null && technologyId.isNotEmpty)
          ? {'technologyId': technologyId}
          : null,
      decode: (json) => Decoders.list(json, WorkshopWorkflow.fromJson),
    );
  }

  Future<Workflow> create(CreateWorkflowInput payload) {
    return _api.post(
      '/workflows',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Workflow.fromJson),
    );
  }

  Future<Workflow> update(String workflowId, UpdateWorkflowInput payload) {
    return _api.put(
      '/workflows/$workflowId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Workflow.fromJson),
    );
  }

  Future<void> delete(String workflowId) {
    return _api.delete<void>('/workflows/$workflowId');
  }

  Future<void> setWorkshopStatus(
    String workshopId,
    String workflowId,
    SetWorkshopWorkflowInput payload,
  ) {
    return _api.post<void>(
      '/workshops/$workshopId/workflows/$workflowId/status',
      body: payload.toJson(),
    );
  }

  Future<void> linkToWorkshop(
    String workshopId,
    LinkWorkshopWorkflowInput payload,
  ) {
    return _api.post<void>(
      '/workshops/$workshopId/workflows',
      body: payload.toJson(),
    );
  }

  Future<void> unlinkFromWorkshop(String workshopId, String workflowId) {
    return _api.delete<void>('/workshops/$workshopId/workflows/$workflowId');
  }
}
