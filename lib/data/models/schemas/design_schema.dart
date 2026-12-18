// Port từ shared/schemas/design.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../design.dart';

part 'design_schema.g.dart';

/// Số mũi và số màu của một file thêu. Hai con số đi **cùng một lần ghi**, và số gõ tay ở đây
/// thắng mọi lần máy đọc về sau.
@JsonSerializable(createFactory: false)
class SetStitchCountFormInput {
  const SetStitchCountFormInput({
    required this.stitchCount,
    required this.colorCount,
  });

  /// Số nguyên 1..5.000.000.
  final int stitchCount;

  /// Số nguyên 1..999.
  final int colorCount;

  Map<String, dynamic> toJson() => _$SetStitchCountFormInputToJson(this);
}

/// Gắn một tệp thiết kế vào dòng đơn — cùng hình dạng với [CreateDesignInput].
typedef CreateDesignFormInput = CreateDesignInput;
