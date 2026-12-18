import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/data/models/order.dart';
import 'package:gt_mobile/features/orders/order_list_filter.dart';

const _seeds = 1000;

T? _maybe<T>(Random r, T Function() make) => r.nextBool() ? make() : null;

T _pick<T>(Random r, List<T> values) => values[r.nextInt(values.length)];

DateTime _randomDay(Random r) => DateTime(
  2020 + r.nextInt(8),
  1 + r.nextInt(12),
  1 + r.nextInt(28),
  r.nextInt(24),
  r.nextInt(60),
);

DayRange _randomRange(Random r) {
  final start = _randomDay(r);
  return DayRange(
    start,
    start.add(Duration(days: r.nextInt(400), hours: r.nextInt(24))),
  );
}

/// Tập con ngẫu nhiên (có thể rỗng) của các giá trị trong bảng lựa chọn.
Set<String> _subset(Random r, List<(String, String)> options) => {
  for (final (value, _) in options)
    if (r.nextInt(3) == 0) value,
};

List<String> _codes(Random r) =>
    List.generate(r.nextInt(4), (_) => 'C${r.nextInt(1 << 16)}');

OrderAdvancedFilter _randomFilter(Random r) {
  var f = OrderAdvancedFilter(
    sellers: [
      for (var i = r.nextInt(4); i > 0; i--)
        SellerRef(id: 's${r.nextInt(1 << 20)}', name: 'n${r.nextInt(999)}'),
    ],
    dates: _maybe(r, () => _randomRange(r)),
    itemStatuses: _subset(r, itemStatusOptions),
    procedureStatuses: _subset(r, procedureStatusOptions),
    slaLevel: _maybe(r, () => 1 + r.nextInt(4)),
    lateOnly: r.nextBool(),
    tracking: _maybe(r, () => _pick(r, OrderPresenceFilter.values)),
    shippingLabel: _maybe(r, () => _pick(r, OrderPresenceFilter.values)),
    redesign: _maybe(r, () => _pick(r, OrderPresenceFilter.values)),
    operatorPreview: _maybe(r, () => _pick(r, OrderPresenceFilter.values)),
    warehouseExport: _maybe(
      r,
      () => _pick(r, OrderFilterWarehouseExport.values),
    ),
    technologies: [
      for (var i = r.nextInt(3); i > 0; i--)
        TechnologyRef(id: 't${r.nextInt(1 << 16)}', label: 'l$i'),
    ],
  );
  for (final kind in CodeListKind.values) {
    f = f.withCodes(kind, _codes(r));
  }
  return f;
}

/// Mô hình tham chiếu: liệt kê từng nhóm lọc bật/tắt độc lập với cài đặt.
Map<String, bool> _groups(OrderAdvancedFilter f) => {
  'sellers': f.sellers.isNotEmpty,
  'dates': f.dates != null,
  'itemStatuses': f.itemStatuses.isNotEmpty,
  'procedureStatuses': f.procedureStatuses.isNotEmpty,
  'sla': f.slaLevel != null,
  'late': f.lateOnly,
  'tracking': f.tracking != null,
  'shippingLabel': f.shippingLabel != null,
  'redesign': f.redesign != null,
  'operatorPreview': f.operatorPreview != null,
  'warehouseExport': f.warehouseExport != null,
  'technologies': f.technologies.isNotEmpty,
  for (final k in CodeListKind.values) k.name: f.codesOf(k).isNotEmpty,
};

/// Các phép "xoá đúng một nhóm" — khoá trùng với [_groups].
Map<String, OrderAdvancedFilter Function(OrderAdvancedFilter)> _clearers = {
  'sellers': (f) => f.copyWith(sellers: const []),
  'dates': (f) => f.copyWith(dates: () => null),
  'itemStatuses': (f) => f.copyWith(itemStatuses: const {}),
  'procedureStatuses': (f) => f.copyWith(procedureStatuses: const {}),
  'sla': (f) => f.copyWith(slaLevel: () => null),
  'late': (f) => f.copyWith(lateOnly: false),
  'tracking': (f) => f.copyWith(tracking: () => null),
  'shippingLabel': (f) => f.copyWith(shippingLabel: () => null),
  'redesign': (f) => f.copyWith(redesign: () => null),
  'operatorPreview': (f) => f.copyWith(operatorPreview: () => null),
  'warehouseExport': (f) => f.copyWith(warehouseExport: () => null),
  'technologies': (f) => f.copyWith(technologies: const []),
  for (final k in CodeListKind.values) k.name: (f) => f.withCodes(k, const []),
};

void main() {
  test('activeCount đếm đúng số nhóm lọc đang bật; isEmpty khi bằng 0', () {
    final r = Random(1);
    for (var i = 0; i < _seeds; i++) {
      final f = _randomFilter(r);
      expect(f.activeCount, _groups(f).values.where((on) => on).length);
      expect(f.isEmpty, f.activeCount == 0);
    }
    expect(const OrderAdvancedFilter().isEmpty, isTrue);
  });

  test(
    'toSearch chuyển từng trường sang OrderFilter, bỏ trống thì không gửi',
    () {
      final r = Random(2);
      for (var i = 0; i < _seeds; i++) {
        final f = _randomFilter(r);
        final page = 1 + r.nextInt(50), size = 1 + r.nextInt(200);
        final keyword = _maybe(r, () => 'k${r.nextInt(9999)}');
        final status = _maybe(r, () => 'st${r.nextInt(10)}');
        final json = f
            .toSearch(
              page: page,
              pageSize: size,
              keyword: keyword,
              status: status,
            )
            .toJson();
        final reason = 'i=$i $json';
        Object? listOrNull(Iterable<String> v) => v.isEmpty ? null : v.toList();

        expect(json['page'], page, reason: reason);
        expect(json['pageSize'], size, reason: reason);
        expect(json['keyword'], keyword, reason: reason);
        expect(json['status'], status, reason: reason);

        // Một khách → sellerId; nhiều khách → sellerIds; không bao giờ gửi cả hai.
        final ids = [for (final s in f.sellers) s.id];
        expect(json['sellerId'], ids.length == 1 ? ids.single : null);
        expect(json['sellerIds'], ids.length > 1 ? ids : null, reason: reason);

        expect(
          (json['itemStatuses'] as List?)?.toSet(),
          f.itemStatuses.isEmpty ? null : f.itemStatuses,
          reason: reason,
        );
        expect(
          (json['procedureStatuses'] as List?)?.toSet(),
          f.procedureStatuses.isEmpty ? null : f.procedureStatuses,
          reason: reason,
        );
        expect(json['slaLevel'], f.slaLevel?.toString(), reason: reason);
        expect(
          json['lateProduction'],
          f.lateOnly ? true : null,
          reason: reason,
        );
        expect(json['tracking'], f.tracking?.name, reason: reason);
        expect(json['shippingLabel'], f.shippingLabel?.name, reason: reason);
        expect(json['redesign'], f.redesign?.name, reason: reason);
        expect(
          json['operatorPreview'],
          f.operatorPreview?.name,
          reason: reason,
        );
        expect(
          json['warehouseExport'],
          f.warehouseExport?.name,
          reason: reason,
        );
        expect(
          json['technologyIds'],
          listOrNull([for (final t in f.technologies) t.id]),
          reason: reason,
        );
        for (final kind in CodeListKind.values) {
          expect(json[kind.name], listOrNull(f.codesOf(kind)), reason: reason);
        }
        expect(json.containsKey('fromDate'), f.dates != null, reason: reason);
        expect(json.containsKey('toDate'), f.dates != null, reason: reason);
      }
    },
  );

  test('copyWith rỗng giữ nguyên; xoá một nhóm chỉ giảm đúng nhóm đó', () {
    final r = Random(6);
    expect(
      _clearers.keys.toSet(),
      _groups(const OrderAdvancedFilter()).keys.toSet(),
    );
    for (var i = 0; i < _seeds; i++) {
      final f = _randomFilter(r);
      expect(f.copyWith(), f);
      expect(f.copyWith().hashCode, f.hashCode);

      final before = _groups(f);
      for (final MapEntry(key: name, value: clear) in _clearers.entries) {
        final g = clear(f);
        final after = _groups(g);
        expect(after[name], isFalse, reason: 'i=$i $name');
        for (final other in before.keys) {
          if (other != name) expect(after[other], before[other], reason: name);
        }
        expect(g == f, !before[name]!, reason: 'i=$i $name');
      }
    }
  });

  test('== không phụ thuộc thứ tự trong tập trạng thái; hashCode khớp ==', () {
    final r = Random(7);
    for (var i = 0; i < _seeds; i++) {
      final f = _randomFilter(r);
      final shuffled = f.copyWith(
        itemStatuses: (f.itemStatuses.toList()..shuffle(r)).toSet(),
        procedureStatuses: (f.procedureStatuses.toList()..shuffle(r)).toSet(),
      );
      expect(shuffled, f);
      expect(shuffled.hashCode, f.hashCode);
    }
  });

  test(
    'withCodes thay đúng một loại, rỗng thì bỏ loại; isOverLimit theo trần',
    () {
      final r = Random(8);
      for (var i = 0; i < 300; i++) {
        final f = _randomFilter(r);
        final kind = _pick(r, CodeListKind.values);
        final n = _pick(r, [
          0,
          1 + r.nextInt(5),
          maxCodesPerList,
          maxCodesPerList + 1 + r.nextInt(5),
        ]);
        final list = [for (var k = 0; k < n; k++) 'X$k'];
        final g = f.withCodes(kind, list);

        expect(g.codesOf(kind), list);
        expect(g.codes.containsKey(kind), list.isNotEmpty);
        for (final other in CodeListKind.values) {
          if (other != kind) expect(g.codesOf(other), f.codesOf(other));
        }
        expect(
          g.isOverLimit,
          CodeListKind.values.any((k) => g.codesOf(k).length > maxCodesPerList),
        );
      }
    },
  );

  test(
    'parseCodeList: tách theo mọi dấu ngắt, bỏ rỗng, bỏ trùng giữ thứ tự đầu',
    () {
      final r = Random(9);
      const separators = ['\n', '\r\n', ',', ';', '\t', ' ,\n', ';;'];
      for (var i = 0; i < _seeds; i++) {
        final source = List.generate(
          r.nextInt(12),
          (_) => 'M${r.nextInt(6)}', // ít giá trị → hay trùng
        );
        final text = StringBuffer();
        for (final code in source) {
          text
            ..write(_pick(r, ['', ' ', '  ']))
            ..write(code)
            ..write(_pick(r, ['', ' ']))
            ..write(_pick(r, separators));
        }
        final parsed = parseCodeList(text.toString());
        final expected = <String>[];
        for (final code in source) {
          if (!expected.contains(code)) expected.add(code);
        }
        expect(parsed, expected, reason: 'text=${text.toString()}');
      }
    },
  );

  test('DayRange.lastDays: đủ N ngày, kết thúc hôm nay; N < 1 báo lỗi', () {
    final r = Random(10);
    for (var i = 0; i < _seeds; i++) {
      final today = _randomDay(r);
      final days = 1 + r.nextInt(60);
      final range = DayRange.lastDays(days, today);
      expect(range.end, DateTime(today.year, today.month, today.day));
      // Đếm theo lịch (không theo giờ) để không vướng đổi giờ mùa hè.
      var count = 0;
      for (
        var d = range.start;
        !d.isAfter(range.end);
        d = DateTime(d.year, d.month, d.day + 1)
      ) {
        count++;
      }
      expect(count, days, reason: 'today=$today days=$days');
    }
    expect(
      () => DayRange.lastDays(-r.nextInt(5), DateTime.now()),
      throwsArgumentError,
    );
  });

  test('khoảng ngày: nửa khoảng [00:00 ngày đầu, 00:00 ngày sau ngày cuối) theo giờ máy', () {
    final r = Random(4);
    for (var i = 0; i < _seeds; i++) {
      final range = _randomRange(r);
      final iso = range.toIsoRange();
      final from = DateTime.parse(iso.fromDate);
      final to = DateTime.parse(iso.toDate);
      final reason = 'start=${range.start} end=${range.end} $iso';

      expect(from.isUtc && to.isUtc, isTrue, reason: reason);
      expect(from.toLocal(), range.start, reason: reason);
      final dayAfter = range.end.add(const Duration(days: 1));
      expect(
        to.toLocal(),
        DateTime(dayAfter.year, dayAfter.month, dayAfter.day),
        reason: reason,
      );
      expect(range.end.toUtc().isBefore(to), isTrue, reason: reason);
      expect(from.isBefore(to), isTrue, reason: reason);
    }
  });

  test('khoảng ngày bỏ giờ phút; ngày cuối trước ngày đầu thì báo lỗi', () {
    final r = Random(5);
    for (var i = 0; i < _seeds; i++) {
      final a = _randomDay(r), b = _randomDay(r);
      final startDay = DateTime(a.year, a.month, a.day);
      final endDay = DateTime(b.year, b.month, b.day);
      if (endDay.isBefore(startDay)) {
        expect(() => DayRange(a, b), throwsArgumentError);
      } else {
        final range = DayRange(a, b);
        expect(range.start, startDay);
        expect(range.end, endDay);
        expect(range, DayRange(startDay, endDay));
      }
    }
  });
}
