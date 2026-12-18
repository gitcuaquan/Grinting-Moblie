// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$DashboardQueryToJson(DashboardQuery instance) =>
    <String, dynamic>{
      'view': _$DashboardQueryViewEnumMap[instance.view]!,
      'days': _$DashboardOrdersDailyRangeEnumMap[instance.days]!,
    };

const _$DashboardQueryViewEnumMap = {
  DashboardQueryView.kpis: 'kpis',
  DashboardQueryView.attention: 'attention',
  DashboardQueryView.ordersDaily: 'orders-daily',
  DashboardQueryView.stockAlerts: 'stock-alerts',
};

const _$DashboardOrdersDailyRangeEnumMap = {
  DashboardOrdersDailyRange.d7: 7,
  DashboardOrdersDailyRange.d30: 30,
  DashboardOrdersDailyRange.d90: 90,
  DashboardOrdersDailyRange.unknown: -1,
};
