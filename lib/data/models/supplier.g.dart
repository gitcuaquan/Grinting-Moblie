// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Supplier _$SupplierFromJson(Map<String, dynamic> json) => Supplier(
  id: json['id'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  taxCode: json['taxCode'] as String?,
  contactName: json['contactName'] as String?,
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  address: json['address'] as String?,
  note: json['note'] as String?,
  isActive: json['isActive'] as bool,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$SupplierToJson(Supplier instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'taxCode': ?instance.taxCode,
  'contactName': ?instance.contactName,
  'phone': ?instance.phone,
  'email': ?instance.email,
  'address': ?instance.address,
  'note': ?instance.note,
  'isActive': instance.isActive,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

Map<String, dynamic> _$SupplierSearchParamsToJson(
  SupplierSearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'keyword': ?instance.keyword,
  'fields': ?instance.fields,
  'orderBy': ?_$SupplierOrderByEnumMap[instance.orderBy],
  'isActive': ?instance.isActive,
};

const _$SupplierOrderByEnumMap = {
  SupplierOrderBy.code: 'code',
  SupplierOrderBy.name: 'name',
  SupplierOrderBy.createdAt: 'createdAt',
  SupplierOrderBy.updatedAt: 'updatedAt',
};

SupplierReceiptLine _$SupplierReceiptLineFromJson(Map<String, dynamic> json) =>
    SupplierReceiptLine(
      lineId: json['lineId'] as String,
      documentId: json['documentId'] as String,
      docCode: json['docCode'] as String,
      status: $enumDecode(
        _$SupplierReceiptStatusEnumMap,
        json['status'],
        unknownValue: SupplierReceiptStatus.unknown,
      ),
      occurredAt: json['occurredAt'] as String,
      supplierName: json['supplierName'] as String?,
      supplierDocNo: json['supplierDocNo'] as String?,
      itemKind: $enumDecode(
        _$InventoryItemKindEnumMap,
        json['itemKind'],
        unknownValue: InventoryItemKind.unknown,
      ),
      itemId: json['itemId'] as String,
      sku: json['sku'] as String,
      name: json['name'] as String,
      variantName: json['variantName'] as String?,
      uom: json['uom'] as String?,
      qty: (json['qty'] as num).toInt(),
      unitCost: json['unitCost'] as Money,
      amount: json['amount'] as Money,
      createdByName: json['createdByName'] as String?,
      postedByName: json['postedByName'] as String?,
    );

Map<String, dynamic> _$SupplierReceiptLineToJson(
  SupplierReceiptLine instance,
) => <String, dynamic>{
  'lineId': instance.lineId,
  'documentId': instance.documentId,
  'docCode': instance.docCode,
  'status': _$SupplierReceiptStatusEnumMap[instance.status]!,
  'occurredAt': instance.occurredAt,
  'supplierName': ?instance.supplierName,
  'supplierDocNo': ?instance.supplierDocNo,
  'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
  'itemId': instance.itemId,
  'sku': instance.sku,
  'name': instance.name,
  'variantName': ?instance.variantName,
  'uom': ?instance.uom,
  'qty': instance.qty,
  'unitCost': instance.unitCost,
  'amount': instance.amount,
  'createdByName': ?instance.createdByName,
  'postedByName': ?instance.postedByName,
};

const _$SupplierReceiptStatusEnumMap = {
  SupplierReceiptStatus.draft: 'draft',
  SupplierReceiptStatus.posted: 'posted',
  SupplierReceiptStatus.cancelled: 'cancelled',
  SupplierReceiptStatus.reversed: 'reversed',
  SupplierReceiptStatus.unknown: '__unknown__',
};

const _$InventoryItemKindEnumMap = {
  InventoryItemKind.productVariant: 'product_variant',
  InventoryItemKind.material: 'material',
  InventoryItemKind.unknown: '__unknown__',
};

Map<String, dynamic> _$SupplierReceiptSearchParamsToJson(
  SupplierReceiptSearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
};
