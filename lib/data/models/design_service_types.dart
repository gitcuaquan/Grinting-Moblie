// Type khai báo ngay trong app/services/design.service.ts.

import 'package:json_annotation/json_annotation.dart';

part 'design_service_types.g.dart';

/// Kết quả của `setOversize`.
@JsonSerializable()
class SetOversizeResult {
  const SetOversizeResult({
    required this.orderItemId,
    required this.isPrintOversize,
    required this.changedDesignCount,
  });

  factory SetOversizeResult.fromJson(Map<String, dynamic> json) =>
      _$SetOversizeResultFromJson(json);

  final String orderItemId;
  final bool isPrintOversize;
  final int changedDesignCount;

  Map<String, dynamic> toJson() => _$SetOversizeResultToJson(this);
}

/// Kết quả của `setDesignOversize`.
@JsonSerializable()
class SetDesignOversizeResult {
  const SetDesignOversizeResult({
    required this.designId,
    required this.isPrintOversize,
    required this.changed,
  });

  factory SetDesignOversizeResult.fromJson(Map<String, dynamic> json) =>
      _$SetDesignOversizeResultFromJson(json);

  final String designId;
  final bool isPrintOversize;
  final bool changed;

  Map<String, dynamic> toJson() => _$SetDesignOversizeResultToJson(this);
}
