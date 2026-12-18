// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SellerListItem _$SellerListItemFromJson(Map<String, dynamic> json) =>
    SellerListItem(
      id: json['id'] as String,
      code: json['code'] as String?,
      name: json['name'] as String,
      companyName: json['companyName'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      status: $enumDecode(
        _$AuthUserStatusEnumMap,
        json['status'],
        unknownValue: AuthUserStatus.unknown,
      ),
      orderCount: (json['orderCount'] as num).toInt(),
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$SellerListItemToJson(SellerListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': ?instance.code,
      'name': instance.name,
      'companyName': ?instance.companyName,
      'email': ?instance.email,
      'phone': ?instance.phone,
      'status': _$AuthUserStatusEnumMap[instance.status]!,
      'orderCount': instance.orderCount,
      'createdAt': instance.createdAt,
    };

const _$AuthUserStatusEnumMap = {
  AuthUserStatus.invited: 'invited',
  AuthUserStatus.active: 'active',
  AuthUserStatus.suspended: 'suspended',
  AuthUserStatus.unknown: '__unknown__',
};

Map<String, dynamic> _$SellerSearchParamsToJson(SellerSearchParams instance) =>
    <String, dynamic>{
      'fromDate': ?instance.fromDate,
      'toDate': ?instance.toDate,
      'page': ?instance.page,
      'pageSize': ?instance.pageSize,
      'keyword': ?instance.keyword,
      'status': ?_$AuthUserStatusEnumMap[instance.status],
    };
