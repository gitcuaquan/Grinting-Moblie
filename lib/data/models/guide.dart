// Port từ shared/types/guide.ts.

import 'package:json_annotation/json_annotation.dart';

part 'guide.g.dart';

/// Bài hướng dẫn chi tiết cho nhân viên (`docs/guides/<slug>.md`) — ảnh đã nhúng sẵn trong
/// Markdown.
@JsonSerializable()
class UserGuide {
  const UserGuide({
    required this.slug,
    required this.title,
    required this.markdown,
  });

  factory UserGuide.fromJson(Map<String, dynamic> json) =>
      _$UserGuideFromJson(json);

  final String slug;
  final String title;
  final String markdown;

  Map<String, dynamic> toJson() => _$UserGuideToJson(this);
}
