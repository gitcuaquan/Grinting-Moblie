// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_docs_service_types.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SellerDocPage _$SellerDocPageFromJson(Map<String, dynamic> json) =>
    SellerDocPage(slug: json['slug'] as String, title: json['title'] as String);

Map<String, dynamic> _$SellerDocPageToJson(SellerDocPage instance) =>
    <String, dynamic>{'slug': instance.slug, 'title': instance.title};

SellerDocContent _$SellerDocContentFromJson(Map<String, dynamic> json) =>
    SellerDocContent(
      slug: json['slug'] as String,
      title: json['title'] as String,
      markdown: json['markdown'] as String,
    );

Map<String, dynamic> _$SellerDocContentToJson(SellerDocContent instance) =>
    <String, dynamic>{
      'slug': instance.slug,
      'title': instance.title,
      'markdown': instance.markdown,
    };
