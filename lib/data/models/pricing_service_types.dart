// Type khai báo ngay trong app/services/pricing.service.ts.

import 'package:json_annotation/json_annotation.dart';

part 'pricing_service_types.g.dart';

/// Payload của `endPositionRate`.
@JsonSerializable(createFactory: false)
class EndPositionRateInput {
  const EndPositionRateInput({this.effectiveTo});

  /// Bỏ trống là ngay bây giờ; phải sau mốc bắt đầu của chính bản đó.
  final String? effectiveTo;

  Map<String, dynamic> toJson() => _$EndPositionRateInputToJson(this);
}
