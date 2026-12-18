import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/shared/selection/selection_set.dart';

const _seeds = 500;

List<int> _someKeys(Random r) => List.generate(r.nextInt(8), (_) => r.nextInt(20));

void main() {
  test('chuỗi thao tác ngẫu nhiên: luôn khớp mô hình Set thường', () {
    for (var seed = 0; seed < _seeds; seed++) {
      final r = Random(seed);
      var selection = const SelectionSet<int>();
      final model = <int>{};

      for (var step = 0; step < 40; step++) {
        switch (r.nextInt(5)) {
          case 0:
            final k = r.nextInt(20);
            selection = selection.toggle(k);
            model.contains(k) ? model.remove(k) : model.add(k);
          case 1:
            final k = r.nextInt(20);
            selection = selection.select(k);
            model.add(k);
          case 2:
            final ks = _someKeys(r);
            selection = selection.selectAll(ks);
            model.addAll(ks);
          case 3:
            final ks = _someKeys(r);
            selection = selection.retainAll(ks);
            model.retainAll(ks.toSet());
          default:
            if (r.nextInt(4) == 0) {
              selection = selection.clear();
              model.clear();
            }
        }
        final reason = 'seed=$seed step=$step';
        expect(selection.keys, model, reason: reason);
        expect(selection.count, model.length, reason: reason);
        // Bật chế độ chọn ⇔ có phần tử được chọn.
        expect(selection.isActive, model.isNotEmpty, reason: reason);
        for (var k = 0; k < 20; k++) {
          expect(selection.contains(k), model.contains(k), reason: reason);
        }
      }
    }
  });

  test('bất biến: thao tác không sửa tập cũ, tập trả ra không sửa được', () {
    for (var seed = 0; seed < _seeds; seed++) {
      final r = Random(seed);
      final base = const SelectionSet<int>().selectAll(_someKeys(r));
      final snapshot = {...base.keys};
      base.toggle(r.nextInt(20));
      base.selectAll(_someKeys(r));
      base.retainAll(_someKeys(r));
      base.clear();
      expect(base.keys, snapshot, reason: 'seed=$seed');
      expect(() => base.keys.add(99), throwsUnsupportedError);
    }
  });

  test('toggle hai lần về như cũ; select đã chọn thì giữ nguyên', () {
    for (var seed = 0; seed < _seeds; seed++) {
      final r = Random(seed);
      final s = const SelectionSet<int>().selectAll(_someKeys(r));
      final k = r.nextInt(20);
      expect(s.toggle(k).toggle(k).keys, s.keys);
      if (s.contains(k)) expect(identical(s.select(k), s), isTrue);
    }
  });

  test('containsAll: đúng khi đủ mọi phần tử và danh sách không rỗng', () {
    for (var seed = 0; seed < _seeds; seed++) {
      final r = Random(seed);
      final s = const SelectionSet<int>().selectAll(_someKeys(r));
      final ks = _someKeys(r);
      expect(s.containsAll(ks), ks.isNotEmpty && ks.every(s.contains),
          reason: 'seed=$seed sel=${s.keys} ks=$ks');
      // Chọn hết thì luôn đủ.
      if (ks.isNotEmpty) expect(s.selectAll(ks).containsAll(ks), isTrue);
    }
  });
}
