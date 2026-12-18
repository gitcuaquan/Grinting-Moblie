// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receivable.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReceivableSellerRow _$ReceivableSellerRowFromJson(Map<String, dynamic> json) =>
    ReceivableSellerRow(
      sellerId: json['sellerId'] as String,
      sellerName: json['sellerName'] as String,
      sellerEmail: json['sellerEmail'] as String?,
      openingBalance: json['openingBalance'] as Money,
      charged: json['charged'] as Money,
      refunded: json['refunded'] as Money,
      paid: json['paid'] as Money,
      paidOut: json['paidOut'] as Money,
      adjusted: json['adjusted'] as Money,
      closingBalance: json['closingBalance'] as Money,
      lastEntryOn: json['lastEntryOn'] as String?,
    );

Map<String, dynamic> _$ReceivableSellerRowToJson(
  ReceivableSellerRow instance,
) => <String, dynamic>{
  'sellerId': instance.sellerId,
  'sellerName': instance.sellerName,
  'sellerEmail': ?instance.sellerEmail,
  'openingBalance': instance.openingBalance,
  'charged': instance.charged,
  'refunded': instance.refunded,
  'paid': instance.paid,
  'paidOut': instance.paidOut,
  'adjusted': instance.adjusted,
  'closingBalance': instance.closingBalance,
  'lastEntryOn': ?instance.lastEntryOn,
};

Map<String, dynamic> _$ReceivableListParamsToJson(
  ReceivableListParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'keyword': ?instance.keyword,
  'balance': ?_$ReceivableListParamsBalanceEnumMap[instance.balance],
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
};

const _$ReceivableListParamsBalanceEnumMap = {
  ReceivableListParamsBalance.debt: 'debt',
  ReceivableListParamsBalance.credit: 'credit',
  ReceivableListParamsBalance.all: 'all',
};

ReceivableListTotals _$ReceivableListTotalsFromJson(
  Map<String, dynamic> json,
) => ReceivableListTotals(
  openingBalance: json['openingBalance'] as Money,
  charged: json['charged'] as Money,
  refunded: json['refunded'] as Money,
  paid: json['paid'] as Money,
  receivable: json['receivable'] as Money,
  payable: json['payable'] as Money,
);

Map<String, dynamic> _$ReceivableListTotalsToJson(
  ReceivableListTotals instance,
) => <String, dynamic>{
  'openingBalance': instance.openingBalance,
  'charged': instance.charged,
  'refunded': instance.refunded,
  'paid': instance.paid,
  'receivable': instance.receivable,
  'payable': instance.payable,
};

ReceivableList _$ReceivableListFromJson(Map<String, dynamic> json) =>
    ReceivableList(
      items: (json['items'] as List<dynamic>)
          .map((e) => ReceivableSellerRow.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
      totalCount: (json['totalCount'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      totals: ReceivableListTotals.fromJson(
        json['totals'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ReceivableListToJson(ReceivableList instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'page': instance.page,
      'pageSize': instance.pageSize,
      'totalCount': instance.totalCount,
      'totalPages': instance.totalPages,
      'totals': instance.totals.toJson(),
    };

ReceivableEntry _$ReceivableEntryFromJson(Map<String, dynamic> json) =>
    ReceivableEntry(
      id: json['id'] as String,
      entryType: $enumDecode(
        _$ReceivableEntryTypeEnumMap,
        json['entryType'],
        unknownValue: ReceivableEntryType.unknown,
      ),
      amount: json['amount'] as Money,
      balanceAfter: json['balanceAfter'] as Money,
      occurredOn: json['occurredOn'] as String,
      orderId: json['orderId'] as String?,
      orderCode: json['orderCode'] as String?,
      itemCode: json['itemCode'] as String?,
      productName: json['productName'] as String?,
      variantSku: json['variantSku'] as String?,
      quantity: (json['quantity'] as num?)?.toInt(),
      note: json['note'] as String?,
      createdByName: json['createdByName'] as String?,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$ReceivableEntryToJson(ReceivableEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'entryType': _$ReceivableEntryTypeEnumMap[instance.entryType]!,
      'amount': instance.amount,
      'balanceAfter': instance.balanceAfter,
      'occurredOn': instance.occurredOn,
      'orderId': ?instance.orderId,
      'orderCode': ?instance.orderCode,
      'itemCode': ?instance.itemCode,
      'productName': ?instance.productName,
      'variantSku': ?instance.variantSku,
      'quantity': ?instance.quantity,
      'note': ?instance.note,
      'createdByName': ?instance.createdByName,
      'createdAt': instance.createdAt,
    };

const _$ReceivableEntryTypeEnumMap = {
  ReceivableEntryType.openingBalance: 'opening_balance',
  ReceivableEntryType.itemCharge: 'item_charge',
  ReceivableEntryType.itemUncharge: 'item_uncharge',
  ReceivableEntryType.itemRefund: 'item_refund',
  ReceivableEntryType.payment: 'payment',
  ReceivableEntryType.payout: 'payout',
  ReceivableEntryType.adjustment: 'adjustment',
  ReceivableEntryType.unknown: '__unknown__',
};

Map<String, dynamic> _$ReceivableEntryParamsToJson(
  ReceivableEntryParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
};

ReceivableStatement _$ReceivableStatementFromJson(Map<String, dynamic> json) =>
    ReceivableStatement(
      items: (json['items'] as List<dynamic>)
          .map((e) => ReceivableEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
      totalCount: (json['totalCount'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      sellerId: json['sellerId'] as String,
      sellerName: json['sellerName'] as String,
      openingBalance: json['openingBalance'] as Money,
      increase: json['increase'] as Money,
      decrease: json['decrease'] as Money,
      closingBalance: json['closingBalance'] as Money,
      hasOpeningEntry: json['hasOpeningEntry'] as bool,
    );

Map<String, dynamic> _$ReceivableStatementToJson(
  ReceivableStatement instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'page': instance.page,
  'pageSize': instance.pageSize,
  'totalCount': instance.totalCount,
  'totalPages': instance.totalPages,
  'sellerId': instance.sellerId,
  'sellerName': instance.sellerName,
  'openingBalance': instance.openingBalance,
  'increase': instance.increase,
  'decrease': instance.decrease,
  'closingBalance': instance.closingBalance,
  'hasOpeningEntry': instance.hasOpeningEntry,
};

const _$ReceivableManualEntryTypeEnumMap = {
  ReceivableManualEntryType.openingBalance: 'opening_balance',
  ReceivableManualEntryType.payment: 'payment',
  ReceivableManualEntryType.payout: 'payout',
  ReceivableManualEntryType.adjustment: 'adjustment',
};
