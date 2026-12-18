// Port từ shared/types/seller.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';
import 'auth.dart';

part 'seller.g.dart';

/// Một dòng trong danh sách Khách Hàng. Gộp sẵn thông tin liên hệ + số đơn để màn danh sách
/// không phải gọi thêm API cho từng khách. `code` là mã khách hàng đối ngoại (CUS-xxxxxx).
@JsonSerializable()
class SellerListItem {
  const SellerListItem({
    required this.id,
    this.code,
    required this.name,
    this.companyName,
    this.email,
    this.phone,
    required this.status,
    required this.orderCount,
    required this.createdAt,
  });

  factory SellerListItem.fromJson(Map<String, dynamic> json) =>
      _$SellerListItemFromJson(json);

  final String id;
  final String? code;
  final String name;
  final String? companyName;
  final String? email;
  final String? phone;
  @JsonKey(unknownEnumValue: AuthUserStatus.unknown)
  final AuthUserStatus status;
  final int orderCount;
  final String createdAt;

  Map<String, dynamic> toJson() => _$SellerListItemToJson(this);
}

/// Danh sách Khách Hàng chỉ lọc theo từ khoá + trạng thái. Khách hàng không gắn xưởng.
@JsonSerializable(createFactory: false)
class SellerSearchParams extends PaginationParams {
  const SellerSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.keyword,
    this.status,
  });

  final String? keyword;
  final AuthUserStatus? status;

  @override
  Map<String, dynamic> toJson() => _$SellerSearchParamsToJson(this);
}
