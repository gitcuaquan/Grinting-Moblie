import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/core/api/persistent_session_store.dart';
import 'package:gt_mobile/core/api/session_store.dart';

/// Kho giả trong bộ nhớ; mỗi lần ghi trễ ngẫu nhiên để lộ lỗi thứ tự ghi.
class _FakeBackend implements SessionBackend {
  _FakeBackend(this.random, {this.failReads = false, this.failWriteRate = 0});

  final Random random;
  final bool failReads;
  final double failWriteRate;
  final data = <String, String>{};

  @override
  Future<Map<String, String>> readAll() async {
    if (failReads) throw StateError('kho hỏng');
    return Map.of(data);
  }

  @override
  Future<void> write(String key, String? value) async {
    await Future<void>.delayed(Duration(microseconds: random.nextInt(300)));
    if (random.nextDouble() < failWriteRate) throw StateError('ghi lỗi');
    value == null ? data.remove(key) : data[key] = value;
  }
}

String? _maybe(Random random) =>
    random.nextInt(4) == 0 ? null : 'v${random.nextInt(1 << 20)}';

/// Áp cùng một thao tác ngẫu nhiên lên cả hai store.
void _randomOp(Random random, List<SessionStore> stores) {
  switch (random.nextInt(3)) {
    case 0:
      final token = _maybe(random);
      for (final s in stores) {
        s.accessToken = token;
      }
    case 1:
      final id = _maybe(random), code = _maybe(random);
      for (final s in stores) {
        s.setWorkshop(id: id, code: code);
      }
    default:
      for (final s in stores) {
        s.clear();
      }
  }
}

void _expectSame(SessionStore actual, SessionStore expected, String reason) {
  expect(actual.accessToken, expected.accessToken, reason: reason);
  expect(actual.workshopId, expected.workshopId, reason: reason);
  expect(actual.workshopCode, expected.workshopCode, reason: reason);
}

void main() {
  const seeds = 300;

  test('mở lại app đọc ra đúng trạng thái cuối, dù ghi trễ lộn xộn', () async {
    for (var seed = 0; seed < seeds; seed++) {
      final random = Random(seed);
      final backend = _FakeBackend(random);
      final store = await PersistentSessionStore.load(backend);
      final model = InMemorySessionStore();

      final ops = random.nextInt(30);
      for (var i = 0; i < ops; i++) {
        _randomOp(random, [store, model]);
        // Trong lúc chạy, store luôn khớp mô hình, không phải chờ ghi xong.
        _expectSame(store, model, 'seed=$seed op=$i');
      }
      await store.flush();

      final reopened = await PersistentSessionStore.load(backend);
      _expectSame(reopened, model, 'seed=$seed reopen');
      expect(reopened.hasSession,
          model.accessToken != null && model.workshopCode != null,
          reason: 'seed=$seed');
    }
  });

  test('sau clear thì mở lại là chưa đăng nhập, kho không còn khoá nào', () async {
    for (var seed = 0; seed < seeds; seed++) {
      final random = Random(seed);
      final backend = _FakeBackend(random);
      final store = await PersistentSessionStore.load(backend);
      for (var i = random.nextInt(20); i > 0; i--) {
        _randomOp(random, [store]);
      }
      store.clear();
      await store.flush();

      expect(backend.data, isEmpty, reason: 'seed=$seed');
      expect((await PersistentSessionStore.load(backend)).hasSession, isFalse);
    }
  });

  test('kho đọc lỗi thì coi như chưa đăng nhập; ghi lỗi không làm sai phiên đang chạy',
      () async {
    for (var seed = 0; seed < seeds; seed++) {
      final random = Random(seed);
      final broken = await PersistentSessionStore.load(
          _FakeBackend(random, failReads: true));
      expect(broken.hasSession, isFalse);
      expect(broken.accessToken, isNull);

      final store = await PersistentSessionStore.load(
          _FakeBackend(random, failWriteRate: 0.3));
      final model = InMemorySessionStore();
      for (var i = random.nextInt(30); i > 0; i--) {
        _randomOp(random, [store, model]);
      }
      await store.flush(); // không ném lỗi
      _expectSame(store, model, 'seed=$seed');
    }
  });
}
