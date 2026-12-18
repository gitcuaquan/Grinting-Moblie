/// Lối tắt trên Trang chủ: các màn của web mà 5 tab dưới (Đơn hàng, Báo cáo, Trang chủ, Sản
/// xuất, Kho) không có chỗ. Danh sách và quyền port từ menu web (`layouts/default.vue`,
/// `utils/navigation-permissions.ts`). Phần dữ liệu + lọc + tìm là hàm thuần, test được.
library;

import 'package:material_ui/material_ui.dart';

/// Màn đích của một lối tắt. Màn chưa có trên mobile thì [HomeShortcut.ready] là `false`.
enum HomeDestination {
  gangsheetClusters,
  gangsheetBuilds,
  shipments,
  tracking,
  station,
  expressStation,
  errors,
  qc,
  warehouseDocuments,
  suppliers,
  stocktake,
  products,
  materials,
  catalog,
  norms,
  laborRates,
  costing,
  receivables,
  operations,
  workflow,
  defects,
  gangsheetSettings,
  carriers,
  shippingLines,
  sellers,
  users,
  roles,
  factories,
  machines,
  audit,
  logs,
}

class HomeShortcut {
  const HomeShortcut({
    required this.destination,
    required this.label,
    required this.icon,
    this.permissions = const [],
    this.keywords = const [],
    this.ready = false,
  });

  final HomeDestination destination;
  final String label;
  final IconData icon;

  /// Cần **một** trong các quyền này; rỗng = ai cũng thấy. `admin` thấy tất cả.
  final List<String> permissions;

  /// Từ khoá phụ cho ô tìm chức năng (VD "dst", "phôi").
  final List<String> keywords;

  /// Màn đã làm trên mobile; `false` = bấm báo "sắp có".
  final bool ready;
}

class HomeShortcutGroup {
  const HomeShortcutGroup(this.title, this.items);

  final String title;
  final List<HomeShortcut> items;
}

/// Toàn bộ lối tắt theo nhóm, cùng thứ tự với menu web.
const homeShortcutGroups = <HomeShortcutGroup>[
  HomeShortcutGroup('Vận hành', [
    HomeShortcut(
      destination: HomeDestination.station,
      label: 'Trạm sản xuất',
      icon: Icons.fitness_center_rounded,
      permissions: ['Production.Execute'],
      keywords: ['quét', 'scan', 'trạm'],
    ),
    HomeShortcut(
      destination: HomeDestination.expressStation,
      label: 'Xuất nhanh',
      icon: Icons.bolt_rounded,
      permissions: ['Production.ExpressScan'],
      keywords: ['express', 'quét'],
    ),
    HomeShortcut(
      destination: HomeDestination.qc,
      label: 'Kiểm tra QC',
      icon: Icons.verified_outlined,
      permissions: ['QC.Inspect'],
      keywords: ['chất lượng', 'qc'],
    ),
    HomeShortcut(
      destination: HomeDestination.errors,
      label: 'Xử lý lỗi',
      icon: Icons.report_problem_outlined,
      permissions: ['Production.ErrorReview'],
      keywords: ['lỗi', 'làm lại', 'rework'],
    ),
    HomeShortcut(
      destination: HomeDestination.shipments,
      label: 'Kiểm hàng',
      icon: Icons.inventory_outlined,
      permissions: ['Shipping.Package.View'],
      keywords: ['đóng gói', 'kiện', 'shipment'],
    ),
    HomeShortcut(
      destination: HomeDestination.tracking,
      label: 'Theo dõi tracking',
      icon: Icons.radar_rounded,
      permissions: ['Shipping.Package.View'],
      keywords: ['vận đơn', 'tracking'],
    ),
    HomeShortcut(
      destination: HomeDestination.gangsheetClusters,
      label: 'Tấm cụm',
      icon: Icons.layers_outlined,
      permissions: ['Factory.View'],
      keywords: ['gangsheet', 'gang sheet'],
    ),
    HomeShortcut(
      destination: HomeDestination.gangsheetBuilds,
      label: 'Dựng tấm',
      icon: Icons.image_outlined,
      permissions: ['Factory.View'],
      keywords: ['gangsheet', 'gang sheet'],
    ),
  ]),
  HomeShortcutGroup('Kho và vật tư', [
    HomeShortcut(
      destination: HomeDestination.warehouseDocuments,
      label: 'Phiếu kho',
      icon: Icons.receipt_outlined,
      permissions: ['Inventory.View'],
      keywords: ['nhập kho', 'xuất kho', 'phiếu'],
    ),
    HomeShortcut(
      destination: HomeDestination.stocktake,
      label: 'Kiểm kê',
      icon: Icons.fact_check_outlined,
      permissions: ['Inventory.Count'],
      keywords: ['đếm', 'stocktake'],
    ),
    HomeShortcut(
      destination: HomeDestination.suppliers,
      label: 'Nhà cung cấp',
      icon: Icons.local_shipping_outlined,
      permissions: ['Inventory.View'],
      keywords: ['ncc', 'supplier'],
    ),
    HomeShortcut(
      destination: HomeDestination.products,
      label: 'Phôi',
      icon: Icons.checkroom_outlined,
      permissions: ['Product.View'],
      keywords: ['sản phẩm', 'áo', 'sku', 'product'],
    ),
    HomeShortcut(
      destination: HomeDestination.materials,
      label: 'Vật tư tiêu hao',
      icon: Icons.texture_rounded,
      permissions: ['Material.View'],
      keywords: ['chỉ', 'mực', 'material'],
    ),
    HomeShortcut(
      destination: HomeDestination.catalog,
      label: 'Danh mục',
      icon: Icons.sell_outlined,
      permissions: ['Category.View'],
      keywords: ['catalog', 'nhóm'],
    ),
  ]),
  HomeShortcutGroup('Giá thành và tài chính', [
    HomeShortcut(
      destination: HomeDestination.norms,
      label: 'Định mức',
      icon: Icons.straighten_rounded,
      permissions: ['BaseCost.View'],
      keywords: ['norm', 'chi phí'],
    ),
    HomeShortcut(
      destination: HomeDestination.laborRates,
      label: 'Đơn giá giờ',
      icon: Icons.payments_outlined,
      permissions: ['LaborRate.View'],
      keywords: ['lương', 'nhân công'],
    ),
    HomeShortcut(
      destination: HomeDestination.costing,
      label: 'Phân tích giá',
      icon: Icons.request_quote_outlined,
      permissions: ['BaseCost.View'],
      keywords: ['giá vốn', 'costing'],
    ),
    HomeShortcut(
      destination: HomeDestination.receivables,
      label: 'Công nợ khách',
      icon: Icons.account_balance_wallet_outlined,
      permissions: ['Receivable.Manage'],
      keywords: ['nợ', 'thanh toán', 'seller'],
    ),
  ]),
  HomeShortcutGroup('Thiết lập', [
    HomeShortcut(
      destination: HomeDestination.operations,
      label: 'Công đoạn',
      icon: Icons.checklist_rounded,
      permissions: ['Operation.View'],
    ),
    HomeShortcut(
      destination: HomeDestination.workflow,
      label: 'Quy trình',
      icon: Icons.account_tree_outlined,
      permissions: ['ProductionStep.View'],
      keywords: ['workflow', 'bước'],
    ),
    HomeShortcut(
      destination: HomeDestination.defects,
      label: 'Bộ lỗi',
      icon: Icons.rule_rounded,
      permissions: ['QC.View'],
      keywords: ['lỗi', 'defect'],
    ),
    HomeShortcut(
      destination: HomeDestination.gangsheetSettings,
      label: 'GangSheet',
      icon: Icons.layers_rounded,
      permissions: ['Factory.View'],
      keywords: ['gang sheet', 'khổ'],
    ),
    HomeShortcut(
      destination: HomeDestination.carriers,
      label: 'Đơn vị vận chuyển',
      icon: Icons.local_shipping_rounded,
      permissions: ['Shipping.Config.View'],
      keywords: ['carrier', 'hãng'],
    ),
    HomeShortcut(
      destination: HomeDestination.shippingLines,
      label: 'Dịch vụ vận chuyển',
      icon: Icons.route_outlined,
      permissions: ['Shipping.Config.View'],
      keywords: ['tuyến', 'shipping line'],
    ),
  ]),
  HomeShortcutGroup('Quản trị', [
    HomeShortcut(
      destination: HomeDestination.sellers,
      label: 'Khách hàng',
      icon: Icons.contacts_outlined,
      permissions: ['User.Manage', 'Seller.View'],
      keywords: ['seller'],
    ),
    HomeShortcut(
      destination: HomeDestination.users,
      label: 'Tài khoản',
      icon: Icons.group_outlined,
      permissions: ['admin'],
      keywords: ['nhân viên', 'user'],
    ),
    HomeShortcut(
      destination: HomeDestination.roles,
      label: 'Phân quyền',
      icon: Icons.key_outlined,
      permissions: ['Permission.Manage'],
      keywords: ['vai trò', 'role'],
    ),
    HomeShortcut(
      destination: HomeDestination.factories,
      label: 'Xưởng',
      icon: Icons.factory_outlined,
      permissions: ['Factory.View'],
      keywords: ['workshop', 'nhà máy'],
    ),
    HomeShortcut(
      destination: HomeDestination.machines,
      label: 'Thiết bị',
      icon: Icons.precision_manufacturing_outlined,
      permissions: ['Machine.View'],
      keywords: ['máy', 'machine'],
    ),
    HomeShortcut(
      destination: HomeDestination.audit,
      label: 'Nhật ký',
      icon: Icons.history_rounded,
      permissions: ['Audit.View'],
      keywords: ['audit', 'lịch sử'],
    ),
    HomeShortcut(
      destination: HomeDestination.logs,
      label: 'Log hệ thống',
      icon: Icons.terminal_rounded,
      permissions: ['admin'],
      keywords: ['log'],
    ),
  ]),
];

/// Người dùng thấy lối tắt này không: `admin` thấy tất cả; không đòi quyền thì ai cũng thấy.
bool canSeeShortcut(HomeShortcut s, Set<String> permissions) =>
    s.permissions.isEmpty ||
    permissions.contains('admin') ||
    s.permissions.any(permissions.contains);

/// Lọc nhóm theo quyền; bỏ nhóm không còn mục nào. [permissions] `null` = chưa biết quyền
/// (tải hồ sơ lỗi) → hiện hết, máy chủ vẫn chặn khi vào màn không đủ quyền.
List<HomeShortcutGroup> visibleShortcutGroups(
  List<HomeShortcutGroup> groups,
  Set<String>? permissions,
) {
  if (permissions == null) return groups;
  return [
    for (final g in groups)
      if (g.items.where((s) => canSeeShortcut(s, permissions)).toList()
          case final items when items.isNotEmpty)
        HomeShortcutGroup(g.title, items),
  ];
}

const _accents = {
  'a': 'àáạảãâầấậẩẫăằắặẳẵ',
  'e': 'èéẹẻẽêềếệểễ',
  'i': 'ìíịỉĩ',
  'o': 'òóọỏõôồốộổỗơờớợởỡ',
  'u': 'ùúụủũưừứựửữ',
  'y': 'ỳýỵỷỹ',
  'd': 'đ',
};

final _fold = {
  for (final MapEntry(key: base, value: chars) in _accents.entries)
    for (final c in chars.split('')) c: base,
};

/// Chữ thường, bỏ dấu tiếng Việt, gộp khoảng trắng — để "kiem ke" khớp "Kiểm kê".
String foldVietnamese(String s) {
  final lower = s.toLowerCase();
  final out = StringBuffer();
  for (final ch in lower.split('')) {
    out.write(_fold[ch] ?? ch);
  }
  return out.toString().trim().replaceAll(RegExp(r'\s+'), ' ');
}

/// Tìm lối tắt: mọi từ trong [query] phải có trong tên, tên nhóm hoặc từ khoá (không phân
/// biệt dấu, hoa thường). Mục có tên bắt đầu bằng [query] lên trước, còn lại giữ thứ tự.
/// [query] rỗng → rỗng.
List<({HomeShortcut item, String group})> searchShortcuts(
  List<HomeShortcutGroup> groups,
  String query,
) {
  final words = foldVietnamese(query)
      .split(' ')
      .where((w) => w.isNotEmpty)
      .toList();
  if (words.isEmpty) return const [];
  final q = words.join(' ');
  final hits = <({HomeShortcut item, String group})>[];
  final prefix = <({HomeShortcut item, String group})>[];
  for (final g in groups) {
    for (final s in g.items) {
      final label = foldVietnamese(s.label);
      final haystack = [
        label,
        foldVietnamese(g.title),
        for (final k in s.keywords) foldVietnamese(k),
      ].join(' | ');
      if (!words.every(haystack.contains)) continue;
      (label.startsWith(q) ? prefix : hits).add((item: s, group: g.title));
    }
  }
  return [...prefix, ...hits];
}

/// Lối tắt mặc định của khối "Hay dùng" khi chưa có lượt bấm nào, theo thứ tự ưu tiên —
/// việc hằng ngày ở xưởng trước, cấu hình sau.
const defaultFrequentShortcuts = [
  HomeDestination.station,
  HomeDestination.expressStation,
  HomeDestination.qc,
  HomeDestination.errors,
  HomeDestination.shipments,
  HomeDestination.tracking,
  HomeDestination.warehouseDocuments,
  HomeDestination.stocktake,
  HomeDestination.products,
];

/// Số ô "Hay dùng" (ô cuối của lưới 2 hàng × 4 dành cho nút "Bộ công cụ").
const frequentShortcutLimit = 7;

/// Chọn [limit] lối tắt hay dùng trong các nhóm **đã lọc quyền**: bấm nhiều lên trước; bằng
/// nhau thì theo [defaults]; còn bằng nữa thì theo thứ tự trong danh mục.
List<HomeShortcut> frequentShortcuts(
  List<HomeShortcutGroup> groups,
  Map<HomeDestination, int> usage, {
  List<HomeDestination> defaults = defaultFrequentShortcuts,
  int limit = frequentShortcutLimit,
}) {
  final all = [for (final g in groups) ...g.items];
  int defaultRank(HomeShortcut s) {
    final i = defaults.indexOf(s.destination);
    return i < 0 ? defaults.length : i;
  }

  final order = {for (var i = 0; i < all.length; i++) all[i]: i};
  final sorted = [...all]
    ..sort((a, b) {
      final byUse = (usage[b.destination] ?? 0) - (usage[a.destination] ?? 0);
      if (byUse != 0) return byUse;
      final byDefault = defaultRank(a) - defaultRank(b);
      if (byDefault != 0) return byDefault;
      return order[a]! - order[b]!;
    });
  return sorted.take(limit).toList();
}
