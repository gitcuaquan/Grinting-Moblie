// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_service_types.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$ReconcileCarrierConfirmedCreatedToJson(
  ReconcileCarrierConfirmedCreated instance,
) => <String, dynamic>{
  'evidence': instance.evidence,
  'externalReference': instance.externalReference,
  'trackingNumber': ?instance.trackingNumber,
};

Map<String, dynamic> _$ReconcileCarrierConfirmedNotCreatedToJson(
  ReconcileCarrierConfirmedNotCreated instance,
) => <String, dynamic>{'evidence': instance.evidence};

ReconcileCarrierResult _$ReconcileCarrierResultFromJson(
  Map<String, dynamic> json,
) => ReconcileCarrierResult(
  orderId: json['orderId'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$ReconcileCarrierResultToJson(
  ReconcileCarrierResult instance,
) => <String, dynamic>{'orderId': instance.orderId, 'status': instance.status};

Map<String, dynamic> _$ChooseCarrierInputToJson(ChooseCarrierInput instance) =>
    <String, dynamic>{
      'orderIds': instance.orderIds,
      'carrierId': instance.carrierId,
      'serviceCode': instance.serviceCode,
      'ignoreActive': ?instance.ignoreActive,
    };

ChooseCarrierResultOrder _$ChooseCarrierResultOrderFromJson(
  Map<String, dynamic> json,
) => ChooseCarrierResultOrder(
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  status: json['status'] as String,
  message: json['message'] as String,
  trackingNumber: json['trackingNumber'] as String?,
);

Map<String, dynamic> _$ChooseCarrierResultOrderToJson(
  ChooseCarrierResultOrder instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'status': instance.status,
  'message': instance.message,
  'trackingNumber': ?instance.trackingNumber,
};

ChooseCarrierResult _$ChooseCarrierResultFromJson(Map<String, dynamic> json) =>
    ChooseCarrierResult(
      orders: (json['orders'] as List<dynamic>)
          .map(
            (e) => ChooseCarrierResultOrder.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      created: (json['created'] as num).toInt(),
      uncertain: (json['uncertain'] as num).toInt(),
      rejected: (json['rejected'] as num).toInt(),
    );

Map<String, dynamic> _$ChooseCarrierResultToJson(
  ChooseCarrierResult instance,
) => <String, dynamic>{
  'orders': instance.orders.map((e) => e.toJson()).toList(),
  'created': instance.created,
  'uncertain': instance.uncertain,
  'rejected': instance.rejected,
};

RefundShippedResultItem _$RefundShippedResultItemFromJson(
  Map<String, dynamic> json,
) => RefundShippedResultItem(
  itemId: json['itemId'] as String,
  refundAmount: json['refundAmount'] as Money,
);

Map<String, dynamic> _$RefundShippedResultItemToJson(
  RefundShippedResultItem instance,
) => <String, dynamic>{
  'itemId': instance.itemId,
  'refundAmount': instance.refundAmount,
};

RefundShippedResult _$RefundShippedResultFromJson(Map<String, dynamic> json) =>
    RefundShippedResult(
      refundAmount: json['refundAmount'] as Money,
      items: (json['items'] as List<dynamic>)
          .map(
            (e) => RefundShippedResultItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$RefundShippedResultToJson(
  RefundShippedResult instance,
) => <String, dynamic>{
  'refundAmount': instance.refundAmount,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

UploadManualTrackingLabelResult _$UploadManualTrackingLabelResultFromJson(
  Map<String, dynamic> json,
) => UploadManualTrackingLabelResult(
  key: json['key'] as String,
  url: json['url'] as String,
);

Map<String, dynamic> _$UploadManualTrackingLabelResultToJson(
  UploadManualTrackingLabelResult instance,
) => <String, dynamic>{'key': instance.key, 'url': instance.url};

Map<String, dynamic> _$ListImportBatchesParamsToJson(
  ListImportBatchesParams instance,
) => <String, dynamic>{
  'status': ?instance.status,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
};

Map<String, dynamic> _$GetImportBatchOrdersParamsToJson(
  GetImportBatchOrdersParams instance,
) => <String, dynamic>{'page': ?instance.page, 'pageSize': ?instance.pageSize};

const _$DownloadDesignGangSheetFileEnumMap = {
  DownloadDesignGangSheetFile.preview: 'preview',
  DownloadDesignGangSheetFile.print: 'print',
};
