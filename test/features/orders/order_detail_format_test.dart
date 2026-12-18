import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/data/models/design.dart';
import 'package:gt_mobile/data/models/order.dart';
import 'package:gt_mobile/features/orders/detail/order_detail_format.dart';

const _cases = 1000;

String _word(Random r) {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  return List.generate(1 + r.nextInt(8), (_) => chars[r.nextInt(chars.length)])
      .join();
}

/// Có thể null / rỗng / toàn khoảng trắng / có khoảng trắng hai đầu / chữ thường.
String? _messy(Random r) => switch (r.nextInt(5)) {
      0 => null,
      1 => '',
      2 => ' ' * (1 + r.nextInt(3)),
      3 => ' ${_word(r)}  ',
      _ => _word(r),
    };

String? _clean(String? s) {
  final t = s?.trim();
  return t == null || t.isEmpty ? null : t;
}

void main() {
  test('formatDateTime: đọc ngược ra đúng ngày giờ phút theo giờ máy', () {
    final r = Random(1);
    for (var i = 0; i < _cases; i++) {
      final t = DateTime.utc(2000).add(Duration(minutes: r.nextInt(60 * 24 * 365 * 60)));
      final text = formatDateTime(t);
      final m = RegExp(r'^(\d{2})/(\d{2})/(\d{4}) (\d{2}):(\d{2})$').firstMatch(text);
      expect(m, isNotNull, reason: text);
      final local = t.toLocal();
      expect(
        [for (var g = 1; g <= 5; g++) int.parse(m!.group(g)!)],
        [local.day, local.month, local.year, local.hour, local.minute],
        reason: text,
      );
      expect(formatIsoDateTime(t.toIso8601String()), text);
    }
    expect(formatIsoDateTime(null), isNull);
    for (var i = 0; i < 100; i++) {
      expect(formatIsoDateTime('x${r.nextInt(1 << 30)}'), isNull);
    }
  });

  test('formatAgeHours: đọc ngược ra đúng số giờ đã làm tròn xuống', () {
    final r = Random(2);
    for (var i = 0; i < _cases; i++) {
      final hours = r.nextDouble() * 24 * 60 - 24; // có cả số âm
      final text = formatAgeHours(hours);
      final days = int.tryParse(RegExp(r'(\d+) ngày').firstMatch(text)?.group(1) ?? '') ?? 0;
      final rest = int.tryParse(RegExp(r'(\d+) giờ').firstMatch(text)?.group(1) ?? '') ?? 0;
      final expected = hours <= 0 ? 0 : hours.floor();
      expect(days * 24 + rest, expected, reason: '$hours → $text');
      expect(rest, lessThan(24), reason: text);
      // Có ngày thì không ghi "0 giờ"; không có ngày thì luôn ghi giờ.
      expect(text.contains(' 0 giờ'), isFalse, reason: text);
      expect(days > 0 || text.endsWith('giờ'), isTrue, reason: text);
    }
  });

  test('orderSourceLabel: mã biết thì có tên riêng, mã lạ giữ nguyên, trống thì null', () {
    const known = ['manual', 'import', 'api'];
    final labels = known.map(orderSourceLabel).toList();
    expect(labels.toSet().length, known.length);
    for (var k = 0; k < known.length; k++) {
      expect(labels[k], isNot(known[k]));
      expect(orderSourceLabel('  ${known[k]} '), labels[k]);
    }
    final r = Random(3);
    for (var i = 0; i < _cases; i++) {
      final s = _messy(r);
      final c = _clean(s);
      if (c == null) {
        expect(orderSourceLabel(s), isNull);
      } else if (!known.contains(c)) {
        expect(orderSourceLabel(s), c);
      }
    }
  });

  test('tên loại đơn liên quan và cờ giữ dòng: mỗi giá trị enum một tên, không trùng', () {
    final kinds = OrderReorderKind.values.map(reorderKindLabel).toList();
    expect(kinds.toSet().length, kinds.length);
    final holds = OrderItemHoldKind.values.map(holdKindLabel).toList();
    expect(holds, everyElement(isNotNull));
    expect(holds.toSet().length, holds.length);
    expect(holdKindLabel(null), isNull);
  });

  test('addressLines: bỏ phần trống, cắt khoảng trắng, giữ đúng thứ tự', () {
    final r = Random(4);
    for (var i = 0; i < _cases; i++) {
      final a1 = _messy(r), a2 = _messy(r), city = _messy(r);
      final prov = _messy(r), zip = _messy(r), country = _messy(r);
      final lines = addressLines(
        address1: a1,
        address2: a2,
        city: city,
        province: prov,
        postalCode: zip,
        countryCode: country,
      );
      final reason = '$a1|$a2|$city|$prov|$zip|$country → $lines';

      final provZip = [_clean(prov), _clean(zip)].whereType<String>().join(' ');
      final region = [_clean(city), if (provZip.isNotEmpty) provZip]
          .whereType<String>()
          .join(', ');
      final expected = [
        _clean(a1),
        _clean(a2),
        if (region.isNotEmpty) region,
        _clean(country),
      ].whereType<String>().toList();

      expect(lines, expected, reason: reason);
      for (final line in lines) {
        expect(line, line.trim(), reason: reason);
        expect(line, isNotEmpty, reason: reason);
      }
    }
  });

  test('itemPreviewUrl: mockup đầu tiên có ảnh (ưu tiên thumb), không thì ảnh sản phẩm', () {
    final r = Random(5);
    for (var i = 0; i < _cases; i++) {
      final designs = [
        for (var k = r.nextInt(5); k > 0; k--)
          (
            type: DesignType.values[r.nextInt(DesignType.values.length)],
            url: _messy(r) ?? '',
            thumbUrl: _messy(r),
          ),
      ];
      final product = _messy(r);
      final result = itemPreviewUrl(productImageUrl: product, designs: designs);

      String? expected;
      for (final d in designs) {
        if (d.type != DesignType.mockup) continue;
        expected = _clean(d.thumbUrl) ?? _clean(d.url);
        if (expected != null) break;
      }
      expected ??= _clean(product);
      expect(result, expected, reason: '$designs / $product');
    }
  });
}
