import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/features/home/home_greeting.dart';

/// Từ ngẫu nhiên, có dấu tiếng Việt, không chứa khoảng trắng.
String _word(Random r) {
  const letters = 'abcdeghiklmnopqrstuvxyăâđêôơưáàảãạếềểễệốồổỗộ';
  final len = 1 + r.nextInt(7);
  final w = List.generate(
    len,
    (_) => letters[r.nextInt(letters.length)],
  ).join();
  return w[0].toUpperCase() + w.substring(1);
}

/// Khoảng trắng ngẫu nhiên (≥ [min] ký tự): dấu cách, tab, xuống dòng.
String _space(Random r, {int min = 0}) {
  const spaces = [' ', '  ', '\t', '\n', ' \t '];
  final n = min + r.nextInt(3);
  return List.generate(n, (_) => spaces[r.nextInt(spaces.length)]).join();
}

void main() {
  test('greetingName lấy từ cuối, bỏ mọi khoảng trắng thừa', () {
    final r = Random(2026);
    for (var i = 0; i < 1000; i++) {
      final words = List.generate(1 + r.nextInt(5), (_) => _word(r));
      final fullName = _space(r) + words.join(_space(r, min: 1)) + _space(r);
      expect(greetingName(fullName), words.last, reason: '"$fullName"');
    }
  });

  test('greetingName trả null khi họ tên chỉ có khoảng trắng', () {
    final r = Random(7);
    for (var i = 0; i < 200; i++) {
      expect(greetingName(_space(r)), isNull);
    }
  });
}
