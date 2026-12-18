import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/features/orders/order_row_summary.dart';

const _cases = 1000;

String _word(Random r) {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789/-';
  return List.generate(1 + r.nextInt(10), (_) => chars[r.nextInt(chars.length)])
      .join();
}

/// Chuỗi có thể rỗng / toàn khoảng trắng / có khoảng trắng hai đầu.
String _messy(Random r) => switch (r.nextInt(4)) {
      0 => '',
      1 => ' ' * (1 + r.nextInt(3)),
      2 => '  ${_word(r)} ',
      _ => _word(r),
    };

void main() {
  test('tiến độ: tổng chiếc = tổng SL dương; xong kẹp theo từng dòng; tỉ lệ trong [0,1]', () {
    final r = Random(1);
    for (var i = 0; i < _cases; i++) {
      final lines = [
        for (var k = r.nextInt(8); k > 0; k--)
          (done: r.nextInt(30) - 5, quantity: r.nextInt(25) - 3),
      ];
      final p = OrderProgress.sum(lines);
      final reason = 'i=$i $lines';

      final expectedTotal =
          lines.fold<int>(0, (s, l) => s + max(0, l.quantity));
      final expectedDone = lines.fold<int>(
          0, (s, l) => s + min(max(0, l.done), max(0, l.quantity)));
      expect(p.total, expectedTotal, reason: reason);
      expect(p.done, expectedDone, reason: reason);
      expect(p.done, inInclusiveRange(0, p.total), reason: reason);
      expect(p.ratio, inInclusiveRange(0, 1), reason: reason);
      expect(p.isComplete, p.total > 0 && p.done == p.total, reason: reason);
    }
  });

  test('tiến độ cộng dồn: gộp hai nhóm dòng = cộng từng nhóm', () {
    final r = Random(2);
    List<({int done, int quantity})> gen() => [
          for (var k = r.nextInt(6); k > 0; k--)
            (done: r.nextInt(20), quantity: r.nextInt(20)),
        ];
    for (var i = 0; i < _cases; i++) {
      final a = gen(), b = gen();
      final pa = OrderProgress.sum(a), pb = OrderProgress.sum(b);
      final all = OrderProgress.sum([...a, ...b]);
      expect(all.done, pa.done + pb.done);
      expect(all.total, pa.total + pb.total);
    }
  });

  test('nhãn dòng: giữ tên + biến thể đã cắt khoảng trắng, chỉ ghi ×SL khi SL > 1', () {
    final r = Random(3);
    for (var i = 0; i < _cases; i++) {
      final name = _messy(r);
      final variant = r.nextBool() ? null : _messy(r);
      final qty = r.nextInt(6);
      final label =
          orderLineLabel(productName: name, variant: variant, quantity: qty);
      final reason = 'name="$name" variant="$variant" qty=$qty → "$label"';

      final parts = [name.trim(), (variant ?? '').trim()]
          .where((s) => s.isNotEmpty)
          .toList();
      final expected = [
        parts.join(' · '),
        if (qty > 1) '×$qty',
      ].where((s) => s.isNotEmpty).join(' ');
      expect(label, expected, reason: reason);
      expect(label, label.trim(), reason: reason);
    }
  });

  test('số đơn CHỮ-NGÀY-phần còn lại: chỉ giữ phần còn lại', () {
    final r = Random(6);
    const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcxyz';
    const tail = 'ABCDEFGHJKLMNPQRSTUVWXYZ0123456789';
    String pad(int n, int w) => n.toString().padLeft(w, '0');
    for (var i = 0; i < _cases; i++) {
      final prefix = List.generate(
          1 + r.nextInt(4), (_) => letters[r.nextInt(letters.length)]).join();
      // Ngày có thật bất kỳ, ghi dạng yyyyMMdd hoặc yyMMdd.
      final d = DateTime(2000, 1, 1).add(Duration(days: r.nextInt(36500)));
      final date = r.nextBool()
          ? '${d.year}${pad(d.month, 2)}${pad(d.day, 2)}'
          : '${pad(d.year % 100, 2)}${pad(d.month, 2)}${pad(d.day, 2)}';
      final rest = List.generate(
        1 + r.nextInt(3),
        (_) => List.generate(
            1 + r.nextInt(6), (_) => tail[r.nextInt(tail.length)]).join(),
      ).join('-');
      final input = '$prefix-$date-$rest';
      expect(shortOrderNumber(input), rest, reason: input);
      expect(shortOrderNumber('  $input '), rest, reason: input);
    }
  });

  test('số đơn không đúng mẫu thì giữ nguyên (chỉ cắt khoảng trắng)', () {
    final r = Random(7);
    String pad(int n, int w) => n.toString().padLeft(w, '0');
    for (var i = 0; i < _cases; i++) {
      final rest = '${_word(r).replaceAll('-', '')}X';
      final String input;
      switch (r.nextInt(4)) {
        case 0: // ngày không có thật (tháng 13+ hoặc ngày vượt cuối tháng)
          final month = 13 + r.nextInt(87);
          input = 'LF-2026${pad(month, 2)}01-$rest';
        case 1:
          final month = 1 + r.nextInt(12);
          final last = DateTime(2026, month + 1, 0).day;
          input = 'LF-2026${pad(month, 2)}${pad(last + 1 + r.nextInt(99 - last), 2)}-$rest';
        case 2: // tiền tố có số
          input = 'L${r.nextInt(10)}-20260101-$rest';
        default: // thiếu đoạn sau ngày, hoặc không có gạch
          input = r.nextBool() ? 'LF-20260101' : rest;
      }
      expect(shortOrderNumber(input), input, reason: input);
    }
  });

  test('tóm tắt sản phẩm: lấy dòng đầu, đếm phần còn lại', () {
    final r = Random(4);
    for (var i = 0; i < _cases; i++) {
      final labels = List.generate(r.nextInt(6), (_) => _word(r));
      final s = orderProductsSummary(labels);
      expect(s.more, max(0, labels.length - 1));
      expect(s.first, labels.isEmpty ? '' : labels.first);
    }
  });

  test('vận chuyển: bỏ trống/trùng, giữ thứ tự hãng; null khi không có gì', () {
    final r = Random(5);
    for (var i = 0; i < _cases; i++) {
      // Kho nhỏ để hay bị trùng.
      final pool = List.generate(4, (_) => _word(r));
      List<String> pick() => [
            for (var k = r.nextInt(6); k > 0; k--)
              r.nextInt(4) == 0 ? _messy(r) : ' ${pool[r.nextInt(pool.length)]}',
          ];
      final carriers = pick(), tracking = pick();
      final s = orderShippingSummary(
          carrierNames: carriers, trackingNumbers: tracking);
      final reason = 'carriers=$carriers tracking=$tracking';

      final cleanCarriers = <String>[];
      for (final c in carriers.map((c) => c.trim())) {
        if (c.isNotEmpty && !cleanCarriers.contains(c)) cleanCarriers.add(c);
      }
      final cleanTracking = tracking
          .map((t) => t.trim())
          .where((t) => t.isNotEmpty)
          .toSet();

      if (cleanCarriers.isEmpty && cleanTracking.isEmpty) {
        expect(s, isNull, reason: reason);
      } else {
        expect(s!.carriers, cleanCarriers.join(', '), reason: reason);
        expect(s.trackingCount, cleanTracking.length, reason: reason);
      }
    }
  });
}
