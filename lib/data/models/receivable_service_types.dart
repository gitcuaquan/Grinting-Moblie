// Port các kiểu trả về khai vô danh trong app/services/receivable.service.ts.

import 'package:json_annotation/json_annotation.dart';

part 'receivable_service_types.g.dart';

/// `data` của `POST /receivables/{sellerId}/entries`.
@JsonSerializable()
class AddEntryResult {
  const AddEntryResult({required this.id});

  factory AddEntryResult.fromJson(Map<String, dynamic> json) =>
      _$AddEntryResultFromJson(json);

  final String id;

  Map<String, dynamic> toJson() => _$AddEntryResultToJson(this);
}
