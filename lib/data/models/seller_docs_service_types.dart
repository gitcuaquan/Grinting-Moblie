// Port các type khai báo ngay trong app/services/seller-docs.service.ts.

import 'package:json_annotation/json_annotation.dart';

part 'seller_docs_service_types.g.dart';

/// Một trang trong mục lục tài liệu Seller API.
@JsonSerializable()
class SellerDocPage {
  const SellerDocPage({required this.slug, required this.title});

  factory SellerDocPage.fromJson(Map<String, dynamic> json) =>
      _$SellerDocPageFromJson(json);

  final String slug;
  final String title;

  Map<String, dynamic> toJson() => _$SellerDocPageToJson(this);
}

/// Nội dung Markdown của một trang (đã đổi link và tên miền phía server).
@JsonSerializable()
class SellerDocContent extends SellerDocPage {
  const SellerDocContent({
    required super.slug,
    required super.title,
    required this.markdown,
  });

  factory SellerDocContent.fromJson(Map<String, dynamic> json) =>
      _$SellerDocContentFromJson(json);

  final String markdown;

  @override
  Map<String, dynamic> toJson() => _$SellerDocContentToJson(this);
}
