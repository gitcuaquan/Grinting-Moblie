import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/features/home/home_shortcuts.dart';

/// Mọi mã quyền xuất hiện trong danh sách lối tắt, cộng vài mã lạ.
final _allCodes = {
  for (final g in homeShortcutGroups)
    for (final s in g.items) ...s.permissions,
  'Order.View',
  'Foo.Bar',
};

Set<String> _randomPerms(Random r) => {
  for (final c in _allCodes)
    if (r.nextInt(c == 'admin' ? 10 : 3) == 0) c,
};

const _accented =
    'àáạảãâầấậẩẫăằắặẳẵèéẹẻẽêềếệểễìíịỉĩòóọỏõôồốộổỗơờớợởỡùúụủũưừứựửữỳýỵỷỹđ';

void main() {
  final all = [
    for (final g in homeShortcutGroups)
      for (final s in g.items) s,
  ];

  test('danh sách: mỗi màn đích một lối tắt, nhóm không rỗng', () {
    expect(all.map((s) => s.destination).toSet().length, all.length);
    expect(
      all.map((s) => s.destination).toSet(),
      HomeDestination.values.toSet(),
    );
    for (final g in homeShortcutGroups) {
      expect(g.items, isNotEmpty);
    }
  });

  test('lọc quyền: giữ đúng mục được thấy, giữ thứ tự, bỏ nhóm rỗng', () {
    final r = Random(11);
    for (var i = 0; i < 2000; i++) {
      final perms = _randomPerms(r);
      final groups = visibleShortcutGroups(homeShortcutGroups, perms);
      final shown = [
        for (final g in groups)
          for (final s in g.items) s,
      ];
      final admin = perms.contains('admin');
      final expected = all.where(
        (s) =>
            admin || s.permissions.isEmpty || s.permissions.any(perms.contains),
      );
      expect(shown, expected.toList());
      expect(groups.every((g) => g.items.isNotEmpty), isTrue);
      // Thứ tự nhóm giữ như gốc.
      final order = homeShortcutGroups.map((g) => g.title).toList();
      final idx = groups.map((g) => order.indexOf(g.title)).toList();
      expect(idx, [...idx]..sort());
    }
    // Chưa biết quyền → hiện hết.
    expect(visibleShortcutGroups(homeShortcutGroups, null), homeShortcutGroups);
  });

  test(
    'foldVietnamese: bỏ dấu, chữ thường, chỉ còn ký tự ASCII từ chữ có dấu',
    () {
      final r = Random(12);
      for (var i = 0; i < 2000; i++) {
        final s = String.fromCharCodes(
          List.generate(r.nextInt(12), (_) {
            final at = r.nextInt(_accented.length);
            return switch (r.nextInt(3)) {
              0 => _accented.codeUnitAt(at),
              1 => _accented.toUpperCase().codeUnitAt(at),
              _ => 'abc XYZ  '.codeUnitAt(r.nextInt(9)),
            };
          }),
        );
        final f = foldVietnamese(s);
        expect(f, f.toLowerCase());
        expect(f.codeUnits.every((c) => c < 128), isTrue, reason: s);
        expect(foldVietnamese(f), f); // lặp lại không đổi
        expect(f.contains('  '), isFalse);
      }
    },
  );

  test(
    'tìm: gõ tên (có/không dấu, hoa/thường, một phần) thì ra đúng mục, lên đầu',
    () {
      final r = Random(13);
      for (final s in all) {
        final group = homeShortcutGroups.firstWhere((g) => g.items.contains(s));
        for (final q in [
          s.label,
          foldVietnamese(s.label),
          s.label.toUpperCase(),
        ]) {
          final hits = searchShortcuts(homeShortcutGroups, q);
          expect(hits.map((h) => h.item), contains(s), reason: q);
          expect(hits.firstWhere((h) => h.item == s).group, group.title);
          // Mục trùng tên đầy đủ nằm trong nhóm "bắt đầu bằng" → đứng trước mục chỉ chứa.
          final prefixEnd = hits.lastIndexWhere(
            (h) => foldVietnamese(h.item.label).startsWith(foldVietnamese(q)),
          );
          expect(
            hits.indexWhere((h) => h.item == s),
            lessThanOrEqualTo(prefixEnd),
          );
        }
        // Một đoạn bất kỳ của tên (đã bỏ dấu) cũng ra mục đó.
        final folded = foldVietnamese(s.label);
        final a = r.nextInt(folded.length);
        final b = a + 1 + r.nextInt(folded.length - a);
        final part = folded.substring(a, b).trim();
        if (part.isNotEmpty) {
          expect(
            searchShortcuts(homeShortcutGroups, part).map((h) => h.item),
            contains(s),
            reason: part,
          );
        }
      }
    },
  );

  test(
    'tìm: mọi kết quả chứa đủ các từ; truy vấn rỗng → rỗng; không trùng mục',
    () {
      final r = Random(14);
      final vocab = [
        for (final s in all) ...foldVietnamese(s.label).split(' '),
        for (final s in all)
          for (final k in s.keywords) ...foldVietnamese(k).split(' '),
        'zzz',
      ];
      for (var i = 0; i < 1000; i++) {
        final words = List.generate(
          1 + r.nextInt(2),
          (_) => vocab[r.nextInt(vocab.length)],
        );
        final q = words.join(' ');
        final hits = searchShortcuts(homeShortcutGroups, q);
        expect(hits.map((h) => h.item).toSet().length, hits.length);
        for (final h in hits) {
          final hay = [
            foldVietnamese(h.item.label),
            foldVietnamese(h.group),
            for (final k in h.item.keywords) foldVietnamese(k),
          ].join(' | ');
          for (final w in words) {
            expect(hay.contains(w), isTrue, reason: '$q → ${h.item.label}');
          }
        }
        // Mục nào chứa đủ từ mà không có trong kết quả là sai.
        final missing = all.where((s) {
          final g = homeShortcutGroups.firstWhere((g) => g.items.contains(s));
          final hay = [
            foldVietnamese(s.label),
            foldVietnamese(g.title),
            for (final k in s.keywords) foldVietnamese(k),
          ].join(' | ');
          return words.every(hay.contains) && !hits.any((h) => h.item == s);
        });
        expect(missing, isEmpty, reason: q);
      }
      expect(searchShortcuts(homeShortcutGroups, '   '), isEmpty);
    },
  );

  test('hay dùng: đúng số ô, chỉ mục được thấy, bấm nhiều lên trước, hoà thì theo mặc định', () {
    final r = Random(15);
    for (var i = 0; i < 2000; i++) {
      final groups = visibleShortcutGroups(homeShortcutGroups, _randomPerms(r));
      final visible = [for (final g in groups) ...g.items];
      final usage = {
        for (final d in HomeDestination.values)
          if (r.nextInt(3) == 0) d: r.nextInt(6),
      };
      final limit = 1 + r.nextInt(10);
      final picked = frequentShortcuts(groups, usage, limit: limit);
      int use(HomeShortcut s) => usage[s.destination] ?? 0;
      int def(HomeShortcut s) {
        final k = defaultFrequentShortcuts.indexOf(s.destination);
        return k < 0 ? defaultFrequentShortcuts.length : k;
      }

      expect(picked.length, min(limit, visible.length));
      expect(picked.toSet().length, picked.length);
      expect(visible.toSet().containsAll(picked), isTrue);
      // Có thứ tự: lượt bấm giảm dần, hoà thì theo mặc định, rồi theo danh mục.
      for (var k = 1; k < picked.length; k++) {
        final a = picked[k - 1], b = picked[k];
        final key = (
          use(b) - use(a),
          def(a) - def(b),
          visible.indexOf(a) - visible.indexOf(b),
        );
        final first = [key.$1, key.$2, key.$3].firstWhere((x) => x != 0);
        expect(first, lessThan(0), reason: '${a.label} trước ${b.label}');
      }
      // Mục bị loại không được "hơn" mục cuối được chọn.
      if (picked.isNotEmpty) {
        final last = picked.last;
        for (final s in visible.where((s) => !picked.contains(s))) {
          final better =
              use(s) > use(last) ||
              (use(s) == use(last) && def(s) < def(last)) ||
              (use(s) == use(last) &&
                  def(s) == def(last) &&
                  visible.indexOf(s) < visible.indexOf(last));
          expect(better, isFalse, reason: '${s.label} vs ${last.label}');
        }
      }
    }
    // Chưa bấm gì, thấy hết: đúng bộ mặc định theo thứ tự.
    final fresh = frequentShortcuts(homeShortcutGroups, const {});
    expect(
      fresh.map((s) => s.destination),
      defaultFrequentShortcuts.take(frequentShortcutLimit),
    );
  });
}
