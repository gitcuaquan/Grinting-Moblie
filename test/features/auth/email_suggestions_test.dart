import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/features/auth/email_suggestions.dart';

const _alphabet = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789._-';

String _word(Random random, {int min = 1, int max = 12}) => String.fromCharCodes(
      List.generate(min + random.nextInt(max - min + 1),
          (_) => _alphabet.codeUnitAt(random.nextInt(_alphabet.length))),
    );

/// Đổi hoa thường ngẫu nhiên từng ký tự.
String _scrambleCase(Random random, String text) => text
    .split('')
    .map((c) => random.nextBool() ? c.toUpperCase() : c.toLowerCase())
    .join();

void main() {
  const cases = 1000;

  test('mỗi gợi ý = phần tên đã gõ + "@" + một đuôi khớp tiền tố, đúng thứ tự danh sách', () {
    for (var seed = 0; seed < cases; seed++) {
      final random = Random(seed);
      final local = _word(random);
      final domain = commonEmailDomains[random.nextInt(commonEmailDomains.length)];
      // Gõ dở đuôi: từ 0 ký tự (chỉ có "@") tới trọn đuôi, có thể có hoặc không có "@".
      final cut = random.nextInt(domain.length + 1);
      final typedDomain = _scrambleCase(random, domain.substring(0, cut));
      final withAt = cut > 0 || random.nextBool();
      final input = withAt ? '$local@$typedDomain' : local;
      final reason = 'seed=$seed input="$input"';

      final result = emailSuggestions(input);

      final expectedDomains = commonEmailDomains
          .where((d) =>
              d.startsWith(typedDomain.toLowerCase()) &&
              d != typedDomain.toLowerCase())
          .take(5)
          .toList();
      expect(result, expectedDomains.map((d) => '$local@$d').toList(),
          reason: reason);
      for (final suggestion in result) {
        expect(suggestion.split('@'), hasLength(2), reason: reason);
        expect(suggestion.startsWith('$local@'), isTrue, reason: reason);
      }
    }
  });

  test('không gợi ý khi chưa có tên, có nhiều "@", hoặc đuôi đã gõ trọn', () {
    for (var seed = 0; seed < cases; seed++) {
      final random = Random(seed);
      final local = _word(random);
      final domain = commonEmailDomains[random.nextInt(commonEmailDomains.length)];
      final reason = 'seed=$seed';

      expect(emailSuggestions('@${_word(random)}'), isEmpty, reason: reason);
      expect(emailSuggestions('$local@${_word(random)}@${_word(random)}'),
          isEmpty,
          reason: reason);
      expect(
          emailSuggestions('$local@${_scrambleCase(random, domain)}')
              .any((s) => s.toLowerCase() == '$local@$domain'.toLowerCase()),
          isFalse,
          reason: reason);
      expect(emailSuggestions(' ' * random.nextInt(4)), isEmpty, reason: reason);
    }
  });

  test('khoảng trắng hai đầu không ảnh hưởng, số gợi ý không vượt limit', () {
    for (var seed = 0; seed < cases; seed++) {
      final random = Random(seed);
      final input = _word(random);
      final padded = '${' ' * random.nextInt(3)}$input${' ' * random.nextInt(3)}';
      final limit = random.nextInt(commonEmailDomains.length + 2);
      final reason = 'seed=$seed';

      expect(emailSuggestions(padded), emailSuggestions(input), reason: reason);
      expect(emailSuggestions(input, limit: limit).length,
          lessThanOrEqualTo(limit),
          reason: reason);
    }
  });
}
