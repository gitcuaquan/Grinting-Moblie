// Gom mọi service, tương ứng `useServices()` (app/composables/useServices.ts) bên web.

import '../../core/api/api_client.dart';
import 'audit_service.dart';
import 'auth_service.dart';
import 'category_service.dart';
import 'cost_service.dart';
import 'design_service.dart';
import 'employee_card_service.dart';
import 'error_ledger_service.dart';
import 'gangsheet_service.dart';
import 'guide_service.dart';
import 'health_service.dart';
import 'integration_service.dart';
import 'inventory_service.dart';
import 'labor_rate_service.dart';
import 'machine_service.dart';
import 'material_service.dart';
import 'operation_service.dart';
import 'ops_log_service.dart';
import 'order_service.dart';
import 'permission_service.dart';
import 'pricing_service.dart';
import 'product_service.dart';
import 'production_service.dart';
import 'qc_service.dart';
import 'receivable_service.dart';
import 'report_service.dart';
import 'role_service.dart';
import 'seller_docs_service.dart';
import 'seller_service.dart';
import 'shipping_service.dart';
import 'stock_count_service.dart';
import 'supplier_service.dart';
import 'technology_service.dart';
import 'upload_service.dart';
import 'user_service.dart';
import 'workflow_service.dart';
import 'workshop_service.dart';

/// Mọi service dùng chung một [ApiClient]. Tạo một lần khi khởi động app.
class Services {
  Services(this.api)
    : audit = AuditService(api),
      auth = AuthService(api),
      category = CategoryService(api),
      cost = CostService(api),
      design = DesignService(api),
      employeeCard = EmployeeCardService(api),
      errorLedger = ErrorLedgerService(api),
      gangsheet = GangsheetService(api),
      guide = GuideService(api),
      health = HealthService(api),
      integration = IntegrationService(api),
      inventory = InventoryService(api),
      laborRate = LaborRateService(api),
      machine = MachineService(api),
      material = MaterialService(api),
      operation = OperationService(api),
      opsLog = OpsLogService(api),
      order = OrderService(api),
      permission = PermissionService(api),
      pricing = PricingService(api),
      product = ProductService(api),
      production = ProductionService(api),
      qc = QcService(api),
      receivable = ReceivableService(api),
      report = ReportService(api),
      role = RoleService(api),
      sellerDocs = SellerDocsService(api),
      seller = SellerService(api),
      shipping = ShippingService(api),
      stockCount = StockCountService(api),
      supplier = SupplierService(api),
      technology = TechnologyService(api),
      upload = UploadService(api),
      user = UserService(api),
      workflow = WorkflowService(api),
      workshop = WorkshopService(api);

  final ApiClient api;

  final AuditService audit;
  final AuthService auth;
  final CategoryService category;
  final CostService cost;
  final DesignService design;
  final EmployeeCardService employeeCard;
  final ErrorLedgerService errorLedger;
  final GangsheetService gangsheet;
  final GuideService guide;
  final HealthService health;
  final IntegrationService integration;
  final InventoryService inventory;
  final LaborRateService laborRate;
  final MachineService machine;
  final MaterialService material;
  final OperationService operation;
  final OpsLogService opsLog;
  final OrderService order;
  final PermissionService permission;
  final PricingService pricing;
  final ProductService product;
  final ProductionService production;
  final QcService qc;
  final ReceivableService receivable;
  final ReportService report;
  final RoleService role;
  final SellerDocsService sellerDocs;
  final SellerService seller;
  final ShippingService shipping;
  final StockCountService stockCount;
  final SupplierService supplier;
  final TechnologyService technology;
  final UploadService upload;
  final UserService user;
  final WorkflowService workflow;
  final WorkshopService workshop;
}
