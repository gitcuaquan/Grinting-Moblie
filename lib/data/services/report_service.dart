// Port từ app/services/report.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/dashboard.dart';
import '../models/report.dart';
import '../models/report_service_types.dart';
import '../models/schemas/time_standard_schema.dart';

/// Các báo cáo vận hành theo quyền `Report.View`, và một đường xuất file theo quyền riêng
/// `Report.Export`.
///
/// Ba lớp lọc BE luôn áp trước khi tính: khoảng thời gian, xưởng đang chọn, và phạm vi của
/// người xem (`meta.isLimitedToSelf` bật nghĩa là chỉ thấy số của chính mình). Cột tiền chỉ
/// có khi tài khoản được xem tiền — `meta.hasMoneyColumns` nói rõ điều đó.
class ReportService {
  const ReportService(this._api);

  final ApiClient _api;

  /// Hiệu suất nhân công: số bước, số chiếc, giờ công và tỷ lệ hỏng theo từng người.
  Future<ReportPage<WorkforceProductivityRow>> getLabor([
    ReportRangeParams? params,
  ]) {
    return _api.get(
      '/reports/labor',
      query: params?.toJson(),
      decode: (json) => _reportPage(json, WorkforceProductivityRow.fromJson),
    );
  }

  /// Tổng quan năng suất: từng người và từng máy của kỳ, kèm kỳ liền trước và chuỗi theo
  /// ngày. Không có trường tiền.
  Future<ProductivityOverviewReport> getProductivityOverview([
    ReportRangeParams? params,
  ]) {
    return _api.get(
      '/reports/productivity-overview',
      query: params?.toJson(),
      decode: (json) =>
          Decoders.object(json, ProductivityOverviewReport.fromJson),
    );
  }

  /// Báo cáo chi tiết một nhân viên của khối năng suất: kỳ này và kỳ trước, theo ngày, phân
  /// bố thời gian mỗi chiếc, từng mặt hàng so với người khác, máy đã dùng, lý do lỗi và các
  /// vùng lâu nhất.
  Future<ProductivityWorkerDetail> getProductivityWorkerDetail(
    String userId, [
    ReportRangeParams? params,
  ]) {
    return _api.get(
      '/reports/productivity-overview/workers/$userId',
      query: params?.toJson(),
      decode: (json) =>
          Decoders.object(json, ProductivityWorkerDetail.fromJson),
    );
  }

  /// Báo cáo chi tiết một máy của khối năng suất: kỳ này và kỳ trước, theo ngày, người vận
  /// hành, mặt hàng đã chạy và các bước bị huỷ gần nhất.
  Future<ProductivityMachineDetail> getProductivityMachineDetail(
    String machineId, [
    ReportRangeParams? params,
  ]) {
    return _api.get(
      '/reports/productivity-overview/machines/$machineId',
      query: params?.toJson(),
      decode: (json) =>
          Decoders.object(json, ProductivityMachineDetail.fromJson),
    );
  }

  /// Xu hướng năng suất theo ngày nghiệp vụ của xưởng. BE gom sẵn theo ngày, FE chỉ vẽ.
  Future<ReportPage<ProductivityTrendPoint>> getProductivityTrend([
    ReportRangeParams? params,
  ]) {
    return _api.get(
      '/reports/labor/trend',
      query: params?.toJson(),
      decode: (json) => _reportPage(json, ProductivityTrendPoint.fromJson),
    );
  }

  /// Công đoạn của một nhân viên, kèm đối chiếu định mức và hiệu suất.
  Future<ReportPage<StepStandardRow>> getProductivitySteps(
    String userId, [
    ReportRangeParams? params,
  ]) {
    return _api.get(
      '/reports/labor/$userId/steps',
      query: params?.toJson(),
      decode: (json) => _reportPage(json, StepStandardRow.fromJson),
    );
  }

  /// Hiệu suất máy: giờ chạy, giờ có người đứng máy, tỷ lệ khai thác và số bước bị huỷ.
  Future<ReportPage<MachinePerformanceRow>> getMachine([
    ReportRangeParams? params,
  ]) {
    return _api.get(
      '/reports/machine',
      query: params?.toJson(),
      decode: (json) => _reportPage(json, MachinePerformanceRow.fromJson),
    );
  }

  /// Chi tiết một nhân viên: tổng quan, ba lát cắt theo công đoạn, máy và mặt hàng.
  ///
  /// Người chỉ được xem số của chính mình thì BE trả về đúng id của họ dù gọi [userId] nào.
  Future<LaborDetailReport> getLaborDetail(
    String userId, [
    ReportRangeParams? params,
  ]) {
    return _api.get(
      '/reports/labor/$userId',
      query: params?.toJson(),
      decode: (json) => Decoders.object(json, LaborDetailReport.fromJson),
    );
  }

  /// Thời gian làm ra một chiếc theo mặt hàng: thời gian thao tác và thời gian chu kỳ trung
  /// bình. Hai con số khác nhau — chu kỳ gồm cả thời gian chờ giữa các công đoạn.
  Future<ReportPage<ProductProductionRow>> getProductProduction([
    ReportRangeParams? params,
  ]) {
    return _api.get(
      '/reports/production/products',
      query: params?.toJson(),
      decode: (json) => _reportPage(json, ProductProductionRow.fromJson),
    );
  }

  /// Công đoạn nào của một mặt hàng đang tốn thời gian nhất, kèm tỷ trọng trong tổng thời
  /// gian.
  Future<ProductStepReport> getProductSteps(
    String productSku, [
    ReportRangeParams? params,
  ]) {
    return _api.get(
      '/reports/production/products/${Uri.encodeComponent(productSku)}/steps',
      query: params?.toJson(),
      decode: (json) => Decoders.object(json, ProductStepReport.fromJson),
    );
  }

  /// Thông lượng: mốc thời gian từng chặng của mỗi dòng đơn, số giờ chờ giữa các chặng, và
  /// chặng nghẽn nhất trong khoảng đang xem.
  Future<LeadTimeReport> getLeadTime([LeadTimeReportParams? params]) {
    return _api.get(
      '/reports/lead-time',
      query: params?.toJson(),
      decode: (json) => Decoders.object(json, LeadTimeReport.fromJson),
    );
  }

  /// Chỉ số gộp của cả xưởng: phần tiền và hai con số QC, kèm đường chi phí theo ngày.
  /// Màn tài chính dùng cái này; phần chất lượng có báo cáo riêng ở [getQuality].
  Future<WorkshopReport> getWorkshop([ReportRangeParams? params]) {
    return _api.get(
      '/reports/workshop',
      query: params?.toJson(),
      decode: (json) => Decoders.object(json, WorkshopReport.fromJson),
    );
  }

  /// Báo cáo chất lượng: tổng quan, xu hướng theo ngày, và các lát cắt nguyên nhân / nhóm
  /// lỗi / công nghệ / mặt hàng / người kiểm. Bảng chi tiết không đạt đi đường riêng
  /// [getQualityFailures].
  Future<QualityReport> getQuality([ReportRangeParams? params]) {
    return _api.get(
      '/reports/quality',
      query: params?.toJson(),
      decode: (json) => Decoders.object(json, QualityReport.fromJson),
    );
  }

  /// Danh sách lượt kiểm KHÔNG ĐẠT, **phân trang ở server**: lịch sử lỗi không có trần.
  Future<QualityFailurePage> getQualityFailures([
    QualityFailureParams? params,
  ]) {
    return _api.get(
      '/reports/quality/failures',
      query: params?.toJson(),
      decode: (json) => Decoders.object(json, QualityFailurePage.fromJson),
    );
  }

  /// Định mức thời gian của một mặt hàng, kèm số thực tế 30 ngày gần nhất để đối chiếu.
  /// Hệ thống chỉ bày số tham khảo — không bao giờ tự cập nhật định mức.
  Future<TimeStandardReport> getTimeStandards(
    String productId, {
    String? asOf,
  }) {
    return _api.get(
      '/products/$productId/time-standards',
      query: {'asOf': asOf},
      decode: (json) => Decoders.object(json, TimeStandardReport.fromJson),
    );
  }

  /// Đặt/đổi định mức một công đoạn: đóng bản cũ + mở bản mới, không ghi đè lịch sử.
  Future<TimeStandard> setTimeStandard(
    String productId,
    SetTimeStandardInput payload,
  ) {
    return _api.put(
      '/products/$productId/time-standards',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, TimeStandard.fromJson),
    );
  }

  /// Ngừng áp dụng định mức của một công đoạn.
  Future<void> endTimeStandard(String productId, String stepCode) {
    return _api.delete<void>(
      '/products/$productId/time-standards/${Uri.encodeComponent(stepCode)}',
    );
  }

  /// Xuất báo cáo ra file Excel theo quyền `Report.Export` — quyền này tách hẳn khỏi
  /// `Report.View`. Cột người đó không thấy trên màn thì cũng không có trong file. BE ghi
  /// nhật ký mỗi lần xuất. 400 khi mã báo cáo không hợp lệ.
  Future<DownloadedFile> exportReport(
    ReportKind report, [
    LeadTimeReportParams? params,
  ]) {
    return _api.download(
      '/reports/${report.value}/export',
      query: params?.toJson(),
    );
  }

  /// Màn Tổng Quan — số liệu chính (hàng 1). Gọi song song với [getDashboardAttention].
  Future<DashboardKpis> getDashboardKpis() {
    return _api.get(
      '/dashboard',
      query: {'view': 'kpis'},
      decode: (json) => Decoders.object(json, DashboardKpis.fromJson),
    );
  }

  /// Màn Tổng Quan — khối "Cần xử lý": các loại việc đang tắc, mỗi loại kèm vài mẫu.
  Future<DashboardAttention> getDashboardAttention() {
    return _api.get(
      '/dashboard',
      query: {'view': 'attention'},
      decode: (json) => Decoders.object(json, DashboardAttention.fromJson),
    );
  }

  /// Màn Tổng Quan — đơn nhận theo ngày (gộp theo giờ xưởng, đủ mọi ngày, ngày trống = 0,
  /// gồm cả đơn huỷ).
  Future<DashboardOrdersDailyView> getDashboardOrdersDaily(
    DashboardOrdersDailyRange days,
  ) {
    return _api.get(
      '/dashboard',
      query: {'view': 'orders-daily', 'days': days.value},
      decode: (json) =>
          Decoders.object(json, DashboardOrdersDailyView.fromJson),
    );
  }

  /// Màn Tổng Quan — đơn đang cần phôi mà phôi hết tồn hoặc sắp hết (≤ ngưỡng), gộp theo
  /// phôi.
  Future<DashboardStockAlertsView> getDashboardStockAlerts() {
    return _api.get(
      '/dashboard',
      query: {'view': 'stock-alerts'},
      decode: (json) =>
          Decoders.object(json, DashboardStockAlertsView.fromJson),
    );
  }

  /// Tổng quan tài chính theo khoảng ngày: giá trị đơn nhận, chi phí sản xuất/vật tư và
  /// thiệt hại lỗi QC/in lại.
  Future<FinancialOverviewReport> getFinancialOverview([
    ReportRangeParams? params,
  ]) {
    return _api.get(
      '/reports/financial-overview',
      query: params?.toJson(),
      decode: (json) => Decoders.object(json, FinancialOverviewReport.fromJson),
    );
  }

  /// Top phôi tiêu thụ & nguy cơ đứt theo khoảng ngày.
  Future<TopBlanksConsumptionReport> getTopBlanksConsumption([
    TopBlanksConsumptionParams? params,
  ]) {
    return _api.get(
      '/reports/top-blanks-consumption',
      query: params?.toJson(),
      decode: (json) =>
          Decoders.object(json, TopBlanksConsumptionReport.fromJson),
    );
  }

  static ReportPage<T> _reportPage<T>(
    Object? json,
    T Function(Map<String, dynamic> json) decodeRow,
  ) => ReportPage.fromJson(
    json as Map<String, dynamic>,
    (row) => decodeRow(row as Map<String, dynamic>),
  );
}
