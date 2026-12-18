// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'carrier_tracking.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CarrierTrackingManualInfo _$CarrierTrackingManualInfoFromJson(
  Map<String, dynamic> json,
) => CarrierTrackingManualInfo(
  at: json['at'] as String,
  byName: json['byName'] as String?,
  note: json['note'] as String?,
  carrierStatus: $enumDecodeNullable(
    _$CarrierTrackingStatusEnumMap,
    json['carrierStatus'],
    unknownValue: CarrierTrackingStatus.unknown,
  ),
);

Map<String, dynamic> _$CarrierTrackingManualInfoToJson(
  CarrierTrackingManualInfo instance,
) => <String, dynamic>{
  'at': instance.at,
  'byName': ?instance.byName,
  'note': ?instance.note,
  'carrierStatus': ?_$CarrierTrackingStatusEnumMap[instance.carrierStatus],
};

const _$CarrierTrackingStatusEnumMap = {
  CarrierTrackingStatus.labelCreated: 'label_created',
  CarrierTrackingStatus.inWarehouse: 'in_warehouse',
  CarrierTrackingStatus.inTransit: 'in_transit',
  CarrierTrackingStatus.outForDelivery: 'out_for_delivery',
  CarrierTrackingStatus.delivered: 'delivered',
  CarrierTrackingStatus.exception: 'exception',
  CarrierTrackingStatus.unknown: 'unknown',
};

CarrierTrackingEvent _$CarrierTrackingEventFromJson(
  Map<String, dynamic> json,
) => CarrierTrackingEvent(
  description: json['description'] as String?,
  at: json['at'] as String?,
  atRaw: json['atRaw'] as String?,
  location: json['location'] as String?,
);

Map<String, dynamic> _$CarrierTrackingEventToJson(
  CarrierTrackingEvent instance,
) => <String, dynamic>{
  'description': ?instance.description,
  'at': ?instance.at,
  'atRaw': ?instance.atRaw,
  'location': ?instance.location,
};

CarrierTrackingCheckin _$CarrierTrackingCheckinFromJson(
  Map<String, dynamic> json,
) => CarrierTrackingCheckin(
  grossWeight: (json['grossWeight'] as num?)?.toDouble(),
  volumeWeight: (json['volumeWeight'] as num?)?.toDouble(),
  chargeableWeight: (json['chargeableWeight'] as num?)?.toDouble(),
  weightUnit: $enumDecodeNullable(
    _$CarrierTrackingWeightUnitEnumMap,
    json['weightUnit'],
    unknownValue: CarrierTrackingWeightUnit.unknown,
  ),
  length: (json['length'] as num?)?.toDouble(),
  width: (json['width'] as num?)?.toDouble(),
  height: (json['height'] as num?)?.toDouble(),
  dimensionUnit: $enumDecodeNullable(
    _$CarrierTrackingDimensionUnitEnumMap,
    json['dimensionUnit'],
    unknownValue: CarrierTrackingDimensionUnit.unknown,
  ),
  checkedInAt: json['checkedInAt'] as String?,
);

Map<String, dynamic> _$CarrierTrackingCheckinToJson(
  CarrierTrackingCheckin instance,
) => <String, dynamic>{
  'grossWeight': ?instance.grossWeight,
  'volumeWeight': ?instance.volumeWeight,
  'chargeableWeight': ?instance.chargeableWeight,
  'weightUnit': ?_$CarrierTrackingWeightUnitEnumMap[instance.weightUnit],
  'length': ?instance.length,
  'width': ?instance.width,
  'height': ?instance.height,
  'dimensionUnit':
      ?_$CarrierTrackingDimensionUnitEnumMap[instance.dimensionUnit],
  'checkedInAt': ?instance.checkedInAt,
};

const _$CarrierTrackingWeightUnitEnumMap = {
  CarrierTrackingWeightUnit.kg: 'kg',
  CarrierTrackingWeightUnit.g: 'g',
  CarrierTrackingWeightUnit.lb: 'lb',
  CarrierTrackingWeightUnit.unknown: '__unknown__',
};

const _$CarrierTrackingDimensionUnitEnumMap = {
  CarrierTrackingDimensionUnit.cm: 'cm',
  CarrierTrackingDimensionUnit.inch: 'in',
  CarrierTrackingDimensionUnit.unknown: '__unknown__',
};

CarrierTrackingSnapshot _$CarrierTrackingSnapshotFromJson(
  Map<String, dynamic> json,
) => CarrierTrackingSnapshot(
  carrierStatus: json['carrierStatus'] as String?,
  status: $enumDecode(
    _$CarrierTrackingStatusEnumMap,
    json['status'],
    unknownValue: CarrierTrackingStatus.unknown,
  ),
  trackingNumber: json['trackingNumber'] as String?,
  events: (json['events'] as List<dynamic>)
      .map((e) => CarrierTrackingEvent.fromJson(e as Map<String, dynamic>))
      .toList(),
  checkin: json['checkin'] == null
      ? null
      : CarrierTrackingCheckin.fromJson(
          json['checkin'] as Map<String, dynamic>,
        ),
  labelUrl: json['labelUrl'] as String?,
  labelCreatedAt: json['labelCreatedAt'] as String?,
  inTransitAt: json['inTransitAt'] as String?,
  deliveredAt: json['deliveredAt'] as String?,
  destinationArrivedAt: json['destinationArrivedAt'] as String?,
);

Map<String, dynamic> _$CarrierTrackingSnapshotToJson(
  CarrierTrackingSnapshot instance,
) => <String, dynamic>{
  'carrierStatus': ?instance.carrierStatus,
  'status': _$CarrierTrackingStatusEnumMap[instance.status]!,
  'trackingNumber': ?instance.trackingNumber,
  'events': instance.events.map((e) => e.toJson()).toList(),
  'checkin': ?instance.checkin?.toJson(),
  'labelUrl': ?instance.labelUrl,
  'labelCreatedAt': ?instance.labelCreatedAt,
  'inTransitAt': ?instance.inTransitAt,
  'deliveredAt': ?instance.deliveredAt,
  'destinationArrivedAt': ?instance.destinationArrivedAt,
};

CarrierTrackingListItem _$CarrierTrackingListItemFromJson(
  Map<String, dynamic> json,
) => CarrierTrackingListItem(
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderNumber: json['orderNumber'] as String?,
  carrierId: json['carrierId'] as String,
  carrierName: json['carrierName'] as String,
  adapterKey: $enumDecode(
    _$CarrierTrackingAdapterEnumMap,
    json['adapterKey'],
    unknownValue: CarrierTrackingAdapter.unknown,
  ),
  serviceName: json['serviceName'] as String?,
  trackingNumber: json['trackingNumber'] as String?,
  externalReference: json['externalReference'] as String,
  labelCreatedAt: json['labelCreatedAt'] as String,
  inTransitAt: json['inTransitAt'] as String?,
  deliveredAt: json['deliveredAt'] as String?,
  transitDays: (json['transitDays'] as num?)?.toDouble(),
  destinationCountry: json['destinationCountry'] as String?,
  destinationArrivedAt: json['destinationArrivedAt'] as String?,
  vnToDestDays: (json['vnToDestDays'] as num?)?.toDouble(),
  daysSinceTransit: (json['daysSinceTransit'] as num?)?.toDouble(),
  isSlowArrival: json['isSlowArrival'] as bool,
  daysSinceLabel: (json['daysSinceLabel'] as num).toDouble(),
  isSlow: json['isSlow'] as bool,
  status: $enumDecode(
    _$CarrierTrackingFilterStatusEnumMap,
    json['status'],
    unknownValue: CarrierTrackingFilterStatus.unknown,
  ),
  manual: json['manual'] == null
      ? null
      : CarrierTrackingManualInfo.fromJson(
          json['manual'] as Map<String, dynamic>,
        ),
  carrierStatus: json['carrierStatus'] as String?,
  lastEvent: json['lastEvent'] == null
      ? null
      : CarrierTrackingEvent.fromJson(
          json['lastEvent'] as Map<String, dynamic>,
        ),
  checkin: json['checkin'] == null
      ? null
      : CarrierTrackingCheckin.fromJson(
          json['checkin'] as Map<String, dynamic>,
        ),
  fetchedAt: json['fetchedAt'] as String?,
  lastAttemptAt: json['lastAttemptAt'] as String?,
  fetchError: json['fetchError'] as String?,
  nextFetchAt: json['nextFetchAt'] as String?,
);

Map<String, dynamic> _$CarrierTrackingListItemToJson(
  CarrierTrackingListItem instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'orderNumber': ?instance.orderNumber,
  'carrierId': instance.carrierId,
  'carrierName': instance.carrierName,
  'adapterKey': _$CarrierTrackingAdapterEnumMap[instance.adapterKey]!,
  'serviceName': ?instance.serviceName,
  'trackingNumber': ?instance.trackingNumber,
  'externalReference': instance.externalReference,
  'labelCreatedAt': instance.labelCreatedAt,
  'inTransitAt': ?instance.inTransitAt,
  'deliveredAt': ?instance.deliveredAt,
  'transitDays': ?instance.transitDays,
  'destinationCountry': ?instance.destinationCountry,
  'destinationArrivedAt': ?instance.destinationArrivedAt,
  'vnToDestDays': ?instance.vnToDestDays,
  'daysSinceTransit': ?instance.daysSinceTransit,
  'isSlowArrival': instance.isSlowArrival,
  'daysSinceLabel': instance.daysSinceLabel,
  'isSlow': instance.isSlow,
  'status': _$CarrierTrackingFilterStatusEnumMap[instance.status]!,
  'manual': ?instance.manual?.toJson(),
  'carrierStatus': ?instance.carrierStatus,
  'lastEvent': ?instance.lastEvent?.toJson(),
  'checkin': ?instance.checkin?.toJson(),
  'fetchedAt': ?instance.fetchedAt,
  'lastAttemptAt': ?instance.lastAttemptAt,
  'fetchError': ?instance.fetchError,
  'nextFetchAt': ?instance.nextFetchAt,
};

const _$CarrierTrackingAdapterEnumMap = {
  CarrierTrackingAdapter.hpw: 'HPW',
  CarrierTrackingAdapter.kl: 'KL',
  CarrierTrackingAdapter.unknown: '__unknown__',
};

const _$CarrierTrackingFilterStatusEnumMap = {
  CarrierTrackingFilterStatus.labelCreated: 'label_created',
  CarrierTrackingFilterStatus.inWarehouse: 'in_warehouse',
  CarrierTrackingFilterStatus.inTransit: 'in_transit',
  CarrierTrackingFilterStatus.outForDelivery: 'out_for_delivery',
  CarrierTrackingFilterStatus.delivered: 'delivered',
  CarrierTrackingFilterStatus.exception: 'exception',
  CarrierTrackingFilterStatus.unknown: 'unknown',
  CarrierTrackingFilterStatus.notFetched: 'not_fetched',
};

CarrierTrackingDetail _$CarrierTrackingDetailFromJson(
  Map<String, dynamic> json,
) => CarrierTrackingDetail(
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderNumber: json['orderNumber'] as String?,
  carrierId: json['carrierId'] as String,
  carrierName: json['carrierName'] as String,
  adapterKey: $enumDecode(
    _$CarrierTrackingAdapterEnumMap,
    json['adapterKey'],
    unknownValue: CarrierTrackingAdapter.unknown,
  ),
  serviceName: json['serviceName'] as String?,
  trackingNumber: json['trackingNumber'] as String?,
  externalReference: json['externalReference'] as String,
  labelCreatedAt: json['labelCreatedAt'] as String,
  inTransitAt: json['inTransitAt'] as String?,
  deliveredAt: json['deliveredAt'] as String?,
  transitDays: (json['transitDays'] as num?)?.toDouble(),
  destinationCountry: json['destinationCountry'] as String?,
  destinationArrivedAt: json['destinationArrivedAt'] as String?,
  vnToDestDays: (json['vnToDestDays'] as num?)?.toDouble(),
  daysSinceTransit: (json['daysSinceTransit'] as num?)?.toDouble(),
  isSlowArrival: json['isSlowArrival'] as bool,
  daysSinceLabel: (json['daysSinceLabel'] as num).toDouble(),
  isSlow: json['isSlow'] as bool,
  status: $enumDecode(
    _$CarrierTrackingFilterStatusEnumMap,
    json['status'],
    unknownValue: CarrierTrackingFilterStatus.unknown,
  ),
  manual: json['manual'] == null
      ? null
      : CarrierTrackingManualInfo.fromJson(
          json['manual'] as Map<String, dynamic>,
        ),
  carrierStatus: json['carrierStatus'] as String?,
  lastEvent: json['lastEvent'] == null
      ? null
      : CarrierTrackingEvent.fromJson(
          json['lastEvent'] as Map<String, dynamic>,
        ),
  checkin: json['checkin'] == null
      ? null
      : CarrierTrackingCheckin.fromJson(
          json['checkin'] as Map<String, dynamic>,
        ),
  fetchedAt: json['fetchedAt'] as String?,
  lastAttemptAt: json['lastAttemptAt'] as String?,
  fetchError: json['fetchError'] as String?,
  nextFetchAt: json['nextFetchAt'] as String?,
  events: (json['events'] as List<dynamic>)
      .map((e) => CarrierTrackingEvent.fromJson(e as Map<String, dynamic>))
      .toList(),
  labelUrl: json['labelUrl'] as String?,
);

Map<String, dynamic> _$CarrierTrackingDetailToJson(
  CarrierTrackingDetail instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'orderNumber': ?instance.orderNumber,
  'carrierId': instance.carrierId,
  'carrierName': instance.carrierName,
  'adapterKey': _$CarrierTrackingAdapterEnumMap[instance.adapterKey]!,
  'serviceName': ?instance.serviceName,
  'trackingNumber': ?instance.trackingNumber,
  'externalReference': instance.externalReference,
  'labelCreatedAt': instance.labelCreatedAt,
  'inTransitAt': ?instance.inTransitAt,
  'deliveredAt': ?instance.deliveredAt,
  'transitDays': ?instance.transitDays,
  'destinationCountry': ?instance.destinationCountry,
  'destinationArrivedAt': ?instance.destinationArrivedAt,
  'vnToDestDays': ?instance.vnToDestDays,
  'daysSinceTransit': ?instance.daysSinceTransit,
  'isSlowArrival': instance.isSlowArrival,
  'daysSinceLabel': instance.daysSinceLabel,
  'isSlow': instance.isSlow,
  'status': _$CarrierTrackingFilterStatusEnumMap[instance.status]!,
  'manual': ?instance.manual?.toJson(),
  'carrierStatus': ?instance.carrierStatus,
  'lastEvent': ?instance.lastEvent?.toJson(),
  'checkin': ?instance.checkin?.toJson(),
  'fetchedAt': ?instance.fetchedAt,
  'lastAttemptAt': ?instance.lastAttemptAt,
  'fetchError': ?instance.fetchError,
  'nextFetchAt': ?instance.nextFetchAt,
  'events': instance.events.map((e) => e.toJson()).toList(),
  'labelUrl': ?instance.labelUrl,
};

CarrierTrackingRefreshResultItem _$CarrierTrackingRefreshResultItemFromJson(
  Map<String, dynamic> json,
) => CarrierTrackingRefreshResultItem(
  orderId: json['orderId'] as String,
  ok: json['ok'] as bool,
  error: json['error'] as String?,
  item: json['item'] == null
      ? null
      : CarrierTrackingListItem.fromJson(json['item'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CarrierTrackingRefreshResultItemToJson(
  CarrierTrackingRefreshResultItem instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'ok': instance.ok,
  'error': ?instance.error,
  'item': ?instance.item?.toJson(),
};

CarrierTrackingRefreshResult _$CarrierTrackingRefreshResultFromJson(
  Map<String, dynamic> json,
) => CarrierTrackingRefreshResult(
  results: (json['results'] as List<dynamic>)
      .map(
        (e) => CarrierTrackingRefreshResultItem.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList(),
  refreshed: (json['refreshed'] as num).toInt(),
  failed: (json['failed'] as num).toInt(),
);

Map<String, dynamic> _$CarrierTrackingRefreshResultToJson(
  CarrierTrackingRefreshResult instance,
) => <String, dynamic>{
  'results': instance.results.map((e) => e.toJson()).toList(),
  'refreshed': instance.refreshed,
  'failed': instance.failed,
};

CarrierTrackingManualStatusResult _$CarrierTrackingManualStatusResultFromJson(
  Map<String, dynamic> json,
) => CarrierTrackingManualStatusResult(
  items: (json['items'] as List<dynamic>)
      .map((e) => CarrierTrackingListItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  updated: (json['updated'] as num).toInt(),
  skipped: (json['skipped'] as num).toInt(),
);

Map<String, dynamic> _$CarrierTrackingManualStatusResultToJson(
  CarrierTrackingManualStatusResult instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'updated': instance.updated,
  'skipped': instance.skipped,
};

SlowTrackingSummaryByCarrier _$SlowTrackingSummaryByCarrierFromJson(
  Map<String, dynamic> json,
) => SlowTrackingSummaryByCarrier(
  adapterKey: $enumDecode(
    _$CarrierTrackingAdapterEnumMap,
    json['adapterKey'],
    unknownValue: CarrierTrackingAdapter.unknown,
  ),
  count: (json['count'] as num).toInt(),
);

Map<String, dynamic> _$SlowTrackingSummaryByCarrierToJson(
  SlowTrackingSummaryByCarrier instance,
) => <String, dynamic>{
  'adapterKey': _$CarrierTrackingAdapterEnumMap[instance.adapterKey]!,
  'count': instance.count,
};

SlowTrackingSummary _$SlowTrackingSummaryFromJson(Map<String, dynamic> json) =>
    SlowTrackingSummary(
      thresholdDays: (json['thresholdDays'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      byCarrier: (json['byCarrier'] as List<dynamic>)
          .map(
            (e) => SlowTrackingSummaryByCarrier.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      notFetched: (json['notFetched'] as num).toInt(),
      oldestDays: (json['oldestDays'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$SlowTrackingSummaryToJson(
  SlowTrackingSummary instance,
) => <String, dynamic>{
  'thresholdDays': instance.thresholdDays,
  'total': instance.total,
  'byCarrier': instance.byCarrier.map((e) => e.toJson()).toList(),
  'notFetched': instance.notFetched,
  'oldestDays': ?instance.oldestDays,
};

SlowArrivalSummaryByCountry _$SlowArrivalSummaryByCountryFromJson(
  Map<String, dynamic> json,
) => SlowArrivalSummaryByCountry(
  country: json['country'] as String,
  count: (json['count'] as num).toInt(),
);

Map<String, dynamic> _$SlowArrivalSummaryByCountryToJson(
  SlowArrivalSummaryByCountry instance,
) => <String, dynamic>{'country': instance.country, 'count': instance.count};

SlowArrivalSummary _$SlowArrivalSummaryFromJson(Map<String, dynamic> json) =>
    SlowArrivalSummary(
      thresholdDays: (json['thresholdDays'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      byCarrier: (json['byCarrier'] as List<dynamic>)
          .map(
            (e) =>
                SlowArrivalSummaryByCarrier.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      byCountry: (json['byCountry'] as List<dynamic>)
          .map(
            (e) =>
                SlowArrivalSummaryByCountry.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      oldestDays: (json['oldestDays'] as num?)?.toDouble(),
      unavailable: json['unavailable'] as bool,
    );

Map<String, dynamic> _$SlowArrivalSummaryToJson(SlowArrivalSummary instance) =>
    <String, dynamic>{
      'thresholdDays': instance.thresholdDays,
      'total': instance.total,
      'byCarrier': instance.byCarrier.map((e) => e.toJson()).toList(),
      'byCountry': instance.byCountry.map((e) => e.toJson()).toList(),
      'oldestDays': ?instance.oldestDays,
      'unavailable': instance.unavailable,
    };

CarrierTrackingSlowSummaryResponse _$CarrierTrackingSlowSummaryResponseFromJson(
  Map<String, dynamic> json,
) => CarrierTrackingSlowSummaryResponse(
  thresholdDays: (json['thresholdDays'] as num).toInt(),
  total: (json['total'] as num).toInt(),
  byCarrier: (json['byCarrier'] as List<dynamic>)
      .map(
        (e) => SlowTrackingSummaryByCarrier.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  notFetched: (json['notFetched'] as num).toInt(),
  oldestDays: (json['oldestDays'] as num?)?.toDouble(),
  slowArrival: SlowArrivalSummary.fromJson(
    json['slowArrival'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$CarrierTrackingSlowSummaryResponseToJson(
  CarrierTrackingSlowSummaryResponse instance,
) => <String, dynamic>{
  'thresholdDays': instance.thresholdDays,
  'total': instance.total,
  'byCarrier': instance.byCarrier.map((e) => e.toJson()).toList(),
  'notFetched': instance.notFetched,
  'oldestDays': ?instance.oldestDays,
  'slowArrival': instance.slowArrival.toJson(),
};

CarrierTrackingRefreshOutcome _$CarrierTrackingRefreshOutcomeFromJson(
  Map<String, dynamic> json,
) => CarrierTrackingRefreshOutcome(
  orderId: json['orderId'] as String,
  ok: json['ok'] as bool,
  error: json['error'] as String?,
);

Map<String, dynamic> _$CarrierTrackingRefreshOutcomeToJson(
  CarrierTrackingRefreshOutcome instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'ok': instance.ok,
  'error': ?instance.error,
};

Map<String, dynamic> _$TrackingScreenQueryToJson(
  TrackingScreenQuery instance,
) => <String, dynamic>{
  'page': instance.page,
  'pageSize': instance.pageSize,
  'keyword': ?instance.keyword,
  'carrier': ?instance.carrier,
  'status': ?instance.status,
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'deliveredFrom': ?instance.deliveredFrom,
  'deliveredTo': ?instance.deliveredTo,
  'arrivedFrom': ?instance.arrivedFrom,
  'arrivedTo': ?instance.arrivedTo,
  'sort': ?instance.sort,
  'slow': ?instance.slow,
  'slowArrival': ?instance.slowArrival,
};

const _$CarrierTrackingManualStatusEnumMap = {
  CarrierTrackingManualStatus.labelCreated: 'label_created',
  CarrierTrackingManualStatus.inWarehouse: 'in_warehouse',
  CarrierTrackingManualStatus.inTransit: 'in_transit',
  CarrierTrackingManualStatus.outForDelivery: 'out_for_delivery',
  CarrierTrackingManualStatus.delivered: 'delivered',
  CarrierTrackingManualStatus.exception: 'exception',
};
