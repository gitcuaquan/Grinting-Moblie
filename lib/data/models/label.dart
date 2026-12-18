// Port từ shared/types/label.ts.

import 'package:json_annotation/json_annotation.dart';

part 'label.g.dart';

/// Một label trong file (PDF nhiều trang có thể chứa nhiều label).
@JsonSerializable()
class ExtractedLabel {
  const ExtractedLabel({
    this.trackingNumber,
    this.carrierCode,
    this.serviceName,
  });

  factory ExtractedLabel.fromJson(Map<String, dynamic> json) =>
      _$ExtractedLabelFromJson(json);

  final String? trackingNumber;
  final String? carrierCode;
  final String? serviceName;

  Map<String, dynamic> toJson() => _$ExtractedLabelToJson(this);
}

/// Kết quả đọc label qua Lenful Label Services.
@JsonSerializable()
class LabelExtraction {
  const LabelExtraction({
    required this.labels,
    required this.warnings,
    required this.pageCount,
  });

  factory LabelExtraction.fromJson(Map<String, dynamic> json) =>
      _$LabelExtractionFromJson(json);

  final List<ExtractedLabel> labels;
  final List<String> warnings;
  final int pageCount;

  Map<String, dynamic> toJson() => _$LabelExtractionToJson(this);
}
