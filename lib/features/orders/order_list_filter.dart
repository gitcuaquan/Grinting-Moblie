import '../../data/models/order.dart';

/// Khách hàng đã chọn trong bộ lọc — giữ cả tên để hiện lại, API chỉ cần [id].
class SellerRef {
  const SellerRef({required this.id, required this.name});

  final String id;
  final String name;

  @override
  bool operator ==(Object other) =>
      other is SellerRef && other.id == id && other.name == name;

  @override
  int get hashCode => Object.hash(id, name);
}

/// Công nghệ in đã chọn — giữ cả nhãn (`code · name`) để hiện lại, API chỉ cần [id].
class TechnologyRef {
  const TechnologyRef({required this.id, required this.label});

  final String id;
  final String label;

  @override
  bool operator ==(Object other) =>
      other is TechnologyRef && other.id == id && other.label == label;

  @override
  int get hashCode => Object.hash(id, label);
}

/// Khoảng ngày theo lịch, tính cả hai đầu (`start..end`, giờ phút bị bỏ qua).
class DayRange {
  DayRange(DateTime start, DateTime end)
    : start = DateTime(start.year, start.month, start.day),
      end = DateTime(end.year, end.month, end.day) {
    if (this.end.isBefore(this.start)) {
      throw ArgumentError('end trước start: $start > $end');
    }
  }

  /// [days] ngày gần nhất tính đến hết hôm nay ([today]), VD 7 → 6 ngày trước..hôm nay.
  factory DayRange.lastDays(int days, DateTime today) {
    if (days < 1) throw ArgumentError.value(days, 'days', 'phải ≥ 1');
    return DayRange(
      DateTime(today.year, today.month, today.day - (days - 1)),
      today,
    );
  }

  final DateTime start;
  final DateTime end;

  /// Nửa khoảng `[fromDate, toDate)` dạng instant ISO, theo giờ máy: `toDate` là 00:00 ngày
  /// **sau** [end] — không dùng 23:59:59 vì sẽ lọt bản ghi cuối ngày (quy ước BE).
  ({String fromDate, String toDate}) toIsoRange() => (
    fromDate: start.toUtc().toIso8601String(),
    toDate: DateTime(
      end.year,
      end.month,
      end.day + 1,
    ).toUtc().toIso8601String(),
  );

  @override
  bool operator ==(Object other) =>
      other is DayRange && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);
}

/// Chọn nhanh khoảng ngày: số ngày gần nhất tính cả hôm nay.
const datePresetDays = <(int, String)>[
  (1, 'Hôm nay'),
  (7, '7 ngày'),
  (30, '30 ngày'),
];

/// Trạng thái item (chọn nhiều) — khác tab trạng thái đơn ở ngoài danh sách.
const itemStatusOptions = <(String, String)>[
  ('pending', 'Chờ duyệt'),
  ('picked', 'Đã duyệt / xuất phôi'),
  ('processing', 'Đang sản xuất'),
  ('waiting_for_ship', 'Chờ giao'),
  ('shipped', 'Đã giao'),
  ('cancel', 'Đã huỷ'),
];

/// Trạng thái bước sản xuất của từng chiếc trong đơn.
const procedureStatusOptions = <(String, String)>[
  ('pending', 'Chưa bắt đầu'),
  ('running', 'Đang làm'),
  ('done', 'Đã xong'),
];

/// Các loại danh sách mã dán từ nơi khác (Excel, tin nhắn…) để tra hàng loạt.
enum CodeListKind {
  orderNumbers(
    label: 'Số đơn đối tác',
    hint:
        'Số đơn sàn / đối tác hoặc mã tra cứu. Mã gốc ra đủ các phần -P1, -P2.',
    placeholder: 'LF-20261029-G4QTTC\nLF-20261029-85HSBN',
  ),
  orderRefs(
    label: 'Mã đơn',
    hint: 'Mã đơn của xưởng hoặc id đơn.',
    placeholder: 'HNTEST-2609-00005\nHNTEST-2609-00007',
  ),
  itemRefs(
    label: 'Mã item',
    hint: 'Mã dòng (mã đơn + .số dòng) hoặc id item.',
    placeholder: 'HNTEST-2609-00005.1\nHNTEST-2609-00006.3',
  ),
  trackingNumbers(
    label: 'Số tracking',
    hint: 'Số vận đơn hoặc tracking sàn nhập từ file.',
    placeholder: '1Z999AA10123456784\n9400111899223197428490',
  );

  const CodeListKind({
    required this.label,
    required this.hint,
    required this.placeholder,
  });

  final String label;
  final String hint;
  final String placeholder;
}

/// Trần của BE cho một danh sách mã một lượt.
const maxCodesPerList = 500;

/// Tách chuỗi dán vào thành danh sách mã: ngắt theo xuống dòng, dấu phẩy, chấm phẩy, tab;
/// bỏ khoảng trắng hai đầu, bỏ mã rỗng, bỏ trùng (giữ lần xuất hiện đầu).
List<String> parseCodeList(String text) => [
  ...{
    for (final part in text.split(RegExp(r'[\n\r,;\t]+')))
      if (part.trim().isNotEmpty) part.trim(),
  },
];

/// Bộ lọc nâng cao của danh sách đơn (mở bằng nút lọc). Tìm kiếm và tab trạng thái nằm ngoài.
class OrderAdvancedFilter {
  const OrderAdvancedFilter({
    this.sellers = const [],
    this.dates,
    this.itemStatuses = const {},
    this.procedureStatuses = const {},
    this.slaLevel,
    this.lateOnly = false,
    this.tracking,
    this.shippingLabel,
    this.redesign,
    this.operatorPreview,
    this.warehouseExport,
    this.technologies = const [],
    this.codes = const {},
  }) : assert(slaLevel == null || (slaLevel >= 1 && slaLevel <= 4));

  /// Một khách → `sellerId`; nhiều khách → `sellerIds` (khách gửi đơn kiểu V1).
  final List<SellerRef> sellers;
  final DayRange? dates;
  final Set<String> itemStatuses;
  final Set<String> procedureStatuses;

  /// Mức SLA 1..4; `null` = mọi mức.
  final int? slaLevel;

  /// Chỉ đơn chậm sản xuất.
  final bool lateOnly;

  final OrderPresenceFilter? tracking;
  final OrderPresenceFilter? shippingLabel;

  /// File Re-Design (GangSheet). `none` = còn dòng có ảnh in mà chưa dựng file.
  final OrderPresenceFilter? redesign;

  /// Ảnh chụp design cho thợ. `none` = có design thiếu ảnh chụp.
  final OrderPresenceFilter? operatorPreview;
  final OrderFilterWarehouseExport? warehouseExport;
  final List<TechnologyRef> technologies;

  /// Danh sách mã theo loại; loại không có hoặc rỗng = không lọc.
  final Map<CodeListKind, List<String>> codes;

  List<String> codesOf(CodeListKind kind) => codes[kind] ?? const [];

  /// Từng nhóm lọc có đang bật không — mỗi nhóm tính một.
  List<bool> get _groups => [
    sellers.isNotEmpty,
    dates != null,
    itemStatuses.isNotEmpty,
    procedureStatuses.isNotEmpty,
    slaLevel != null,
    lateOnly,
    tracking != null,
    shippingLabel != null,
    redesign != null,
    operatorPreview != null,
    warehouseExport != null,
    technologies.isNotEmpty,
    for (final kind in CodeListKind.values) codesOf(kind).isNotEmpty,
  ];

  /// Số nhóm lọc đang bật — hiện thành số trên nút lọc.
  int get activeCount => _groups.where((on) => on).length;

  bool get isEmpty => activeCount == 0;

  /// Có danh sách mã vượt trần BE → không cho áp dụng.
  bool get isOverLimit =>
      codes.values.any((list) => list.length > maxCodesPerList);

  /// Bộ lọc gửi `POST /orders/search`.
  OrderFilter toSearch({
    required int page,
    required int pageSize,
    String? keyword,
    String? status,
  }) {
    final range = dates?.toIsoRange();
    List<String>? listOrNull(Iterable<String> values) =>
        values.isEmpty ? null : values.toList();

    return OrderFilter(
      page: page,
      pageSize: pageSize,
      keyword: keyword,
      status: status,
      sellerId: sellers.length == 1 ? sellers.single.id : null,
      sellerIds: sellers.length > 1 ? [for (final s in sellers) s.id] : null,
      fromDate: range?.fromDate,
      toDate: range?.toDate,
      itemStatuses: listOrNull(itemStatuses),
      procedureStatuses: listOrNull(procedureStatuses),
      slaLevel: slaLevel?.toString(),
      lateProduction: lateOnly ? true : null,
      tracking: tracking,
      shippingLabel: shippingLabel,
      redesign: redesign,
      operatorPreview: operatorPreview,
      warehouseExport: warehouseExport,
      technologyIds: listOrNull([for (final t in technologies) t.id]),
      orderNumbers: listOrNull(codesOf(CodeListKind.orderNumbers)),
      orderRefs: listOrNull(codesOf(CodeListKind.orderRefs)),
      itemRefs: listOrNull(codesOf(CodeListKind.itemRefs)),
      trackingNumbers: listOrNull(codesOf(CodeListKind.trackingNumbers)),
    );
  }

  /// Đổi một số trường. Trường nullable truyền hàm, VD `dates: () => null` để xoá.
  OrderAdvancedFilter copyWith({
    List<SellerRef>? sellers,
    DayRange? Function()? dates,
    Set<String>? itemStatuses,
    Set<String>? procedureStatuses,
    int? Function()? slaLevel,
    bool? lateOnly,
    OrderPresenceFilter? Function()? tracking,
    OrderPresenceFilter? Function()? shippingLabel,
    OrderPresenceFilter? Function()? redesign,
    OrderPresenceFilter? Function()? operatorPreview,
    OrderFilterWarehouseExport? Function()? warehouseExport,
    List<TechnologyRef>? technologies,
    Map<CodeListKind, List<String>>? codes,
  }) => OrderAdvancedFilter(
    sellers: sellers ?? this.sellers,
    dates: dates != null ? dates() : this.dates,
    itemStatuses: itemStatuses ?? this.itemStatuses,
    procedureStatuses: procedureStatuses ?? this.procedureStatuses,
    slaLevel: slaLevel != null ? slaLevel() : this.slaLevel,
    lateOnly: lateOnly ?? this.lateOnly,
    tracking: tracking != null ? tracking() : this.tracking,
    shippingLabel: shippingLabel != null ? shippingLabel() : this.shippingLabel,
    redesign: redesign != null ? redesign() : this.redesign,
    operatorPreview: operatorPreview != null
        ? operatorPreview()
        : this.operatorPreview,
    warehouseExport: warehouseExport != null
        ? warehouseExport()
        : this.warehouseExport,
    technologies: technologies ?? this.technologies,
    codes: codes ?? this.codes,
  );

  /// Thay danh sách mã của một loại; danh sách rỗng thì bỏ loại đó.
  OrderAdvancedFilter withCodes(CodeListKind kind, List<String> list) =>
      copyWith(
        codes: {
          for (final e in codes.entries)
            if (e.key != kind) e.key: e.value,
          if (list.isNotEmpty) kind: List.unmodifiable(list),
        },
      );

  @override
  bool operator ==(Object other) =>
      other is OrderAdvancedFilter &&
      _listEquals(other.sellers, sellers) &&
      other.dates == dates &&
      _setEquals(other.itemStatuses, itemStatuses) &&
      _setEquals(other.procedureStatuses, procedureStatuses) &&
      other.slaLevel == slaLevel &&
      other.lateOnly == lateOnly &&
      other.tracking == tracking &&
      other.shippingLabel == shippingLabel &&
      other.redesign == redesign &&
      other.operatorPreview == operatorPreview &&
      other.warehouseExport == warehouseExport &&
      _listEquals(other.technologies, technologies) &&
      CodeListKind.values.every(
        (k) => _listEquals(other.codesOf(k), codesOf(k)),
      );

  @override
  int get hashCode => Object.hash(
    Object.hashAll(sellers),
    dates,
    Object.hashAllUnordered(itemStatuses),
    Object.hashAllUnordered(procedureStatuses),
    slaLevel,
    lateOnly,
    tracking,
    shippingLabel,
    redesign,
    operatorPreview,
    warehouseExport,
    Object.hashAll(technologies),
    Object.hashAll([
      for (final k in CodeListKind.values) Object.hashAll(codesOf(k)),
    ]),
  );
}

bool _listEquals<T>(List<T> a, List<T> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

bool _setEquals<T>(Set<T> a, Set<T> b) =>
    a.length == b.length && a.containsAll(b);
