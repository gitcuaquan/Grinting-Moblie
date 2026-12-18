// Port từ shared/schemas/dashboard.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../dashboard.dart';

part 'dashboard_schema.g.dart';

/// Mặc định của biểu đồ "Đơn nhận theo ngày" khi không truyền `days`.
const DashboardOrdersDailyRange dashboardOrdersDailyDefault =
    DashboardOrdersDailyRange.d30;

/// Khối số liệu cần lấy của `GET /dashboard`.
@JsonEnum(alwaysCreate: true)
enum DashboardQueryView {
  kpis,
  attention,
  @JsonValue('orders-daily')
  ordersDaily,
  @JsonValue('stock-alerts')
  stockAlerts,
}

/// Query `GET /api/v1/dashboard`. Một đường, tách khối bằng [view]. [days] chỉ dùng cho
/// `orders-daily`: 7 | 30 | 90, mặc định 30.
@JsonSerializable(createFactory: false)
class DashboardQuery {
  const DashboardQuery({
    required this.view,
    this.days = dashboardOrdersDailyDefault,
  });

  final DashboardQueryView view;

  /// BE báo lỗi "days chỉ nhận 7, 30 hoặc 90" nếu giá trị khác.
  final DashboardOrdersDailyRange days;

  Map<String, dynamic> toJson() => _$DashboardQueryToJson(this);
}
