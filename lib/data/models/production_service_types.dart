// Kiểu trả về khai vô danh trong app/services/production.service.ts.

import 'package:json_annotation/json_annotation.dart';

import 'production.dart';

part 'production_service_types.g.dart';

/// Kết quả `recordLabelPrints`.
@JsonSerializable()
class RecordLabelPrintsResult {
  const RecordLabelPrintsResult({required this.recorded});

  factory RecordLabelPrintsResult.fromJson(Map<String, dynamic> json) =>
      _$RecordLabelPrintsResultFromJson(json);

  /// Số tem đã ghi nhận.
  final int recorded;

  Map<String, dynamic> toJson() => _$RecordLabelPrintsResultToJson(this);
}

/// Kết quả `resolveUnitLabel`.
@JsonSerializable()
class ResolveUnitLabelResult {
  const ResolveUnitLabelResult({required this.context});

  factory ResolveUnitLabelResult.fromJson(Map<String, dynamic> json) =>
      _$ResolveUnitLabelResultFromJson(json);

  final UnitLabelContext context;

  Map<String, dynamic> toJson() => _$ResolveUnitLabelResultToJson(this);
}
