// Port các type khai báo ngay trong app/services/report.service.ts.
//
// Bên web các interface này là bản "khai theo hợp đồng" của đúng các type trong
// shared/types/dashboard.ts (cùng hình dạng). Ở đây dùng typedef trỏ về model trong
// dashboard.dart để không có hai class trùng nhau. `DashboardOrdersDailyRange` và
// `DashboardStockAlertRow` dùng thẳng từ dashboard.dart.

import 'dashboard.dart';

export 'dashboard.dart' show DashboardOrdersDailyRange, DashboardStockAlertRow;

/// Số phôi / đơn / chiếc của một mức cảnh báo tồn.
typedef DashboardStockAlertGroup = DashboardStockAlertSummary;

/// `GET /dashboard?view=stock-alerts`.
typedef DashboardStockAlertsView = DashboardStockAlerts;

/// `GET /dashboard?view=orders-daily`.
typedef DashboardOrdersDailyView = DashboardOrdersDaily;
