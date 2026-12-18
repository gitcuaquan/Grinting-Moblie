import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/core/api/session_store.dart';
import 'package:gt_mobile/data/models/auth.dart';
import 'package:gt_mobile/features/auth/login_session.dart';

/// Sinh dữ liệu đăng nhập ngẫu nhiên (có seed để lặp lại được khi test hỏng).
class _Gen {
  _Gen(int seed) : _random = Random(seed);

  final Random _random;

  String id() => List.generate(8, (_) => _random.nextInt(16).toRadixString(16))
      .join();

  T pick<T>(List<T> values) => values[_random.nextInt(values.length)];

  Workshop workshop() => Workshop(
        id: id(),
        code: 'W${_random.nextInt(1000)}',
        name: 'Xưởng ${id()}',
        status: pick(WorkshopStatus.values),
        timeZone: 'Asia/Ho_Chi_Minh',
        currency: pick(CurrencyCode.values),
        currencyMinorUnits: _random.nextInt(3),
        enableExpressScan: _random.nextBool(),
      );

  List<Workshop> workshops() =>
      List.generate(_random.nextInt(6), (_) => workshop());

  VerifySessionData session(List<Workshop> workshops) => VerifySessionData(
        accessToken: id(),
        expiresAt: DateTime.now().toIso8601String(),
        user: AuthUser(
          id: id(),
          email: '${id()}@example.com',
          fullName: id(),
          userType: pick(AuthUserType.values),
          status: pick(AuthUserStatus.values),
          createdAt: DateTime.now().toIso8601String(),
        ),
        permissions: const [],
        workshops: workshops,
        isWorkshopSelectionRequired: _random.nextBool(),
      );

  /// Xưởng nhớ từ lần trước: lấy một xưởng có trong danh sách, hoặc một id lạ, hoặc chưa có.
  String? rememberedId(List<Workshop> workshops) {
    final roll = _random.nextInt(3);
    if (roll == 0 || workshops.isEmpty) return roll == 1 ? id() : null;
    return pick(workshops).id;
  }
}

void main() {
  const cases = 500;

  test('applyLoginSession giữ xưởng cũ khi và chỉ khi xưởng đó còn trong danh sách và đang chạy',
      () {
    for (var seed = 0; seed < cases; seed++) {
      final gen = _Gen(seed);
      final workshops = gen.workshops();
      final data = gen.session(workshops);
      final rememberedId = gen.rememberedId(workshops);

      final session = InMemorySessionStore()
        ..setWorkshop(id: rememberedId, code: rememberedId == null ? null : 'old');

      final outcome = applyLoginSession(session, data);

      final stillValid = workshops.any(
          (w) => w.id == rememberedId && w.status == WorkshopStatus.active);
      final reason = 'seed=$seed';

      expect(session.accessToken, data.accessToken, reason: reason);
      expect(outcome.needsWorkshopSelection, !stillValid, reason: reason);

      if (stillValid) {
        expect(outcome.workshop!.id, rememberedId, reason: reason);
        expect(outcome.workshop!.status, WorkshopStatus.active, reason: reason);
        expect(session.workshopId, outcome.workshop!.id, reason: reason);
        expect(session.workshopCode, outcome.workshop!.code, reason: reason);
      } else {
        expect(outcome.workshop, isNull, reason: reason);
        expect(session.workshopId, isNull, reason: reason);
        expect(session.workshopCode, isNull, reason: reason);
      }
    }
  });

  test('selectableWorkshops chỉ giữ xưởng đang chạy, đúng thứ tự, không sót', () {
    for (var seed = 0; seed < cases; seed++) {
      final workshops = _Gen(seed).workshops();
      final result = selectableWorkshops(workshops);
      final reason = 'seed=$seed';

      expect(result.every((w) => w.status == WorkshopStatus.active), isTrue,
          reason: reason);
      expect(result,
          workshops.where((w) => w.status == WorkshopStatus.active).toList(),
          reason: reason);
    }
  });

  test('switchTargets = xưởng chọn được trừ xưởng hiện tại; rỗng khi không còn nơi để chuyển',
      () {
    for (var seed = 0; seed < cases; seed++) {
      final gen = _Gen(seed);
      final workshops = gen.workshops();
      final currentId = gen.rememberedId(workshops);
      final targets = switchTargets(workshops, currentId);
      final selectable = selectableWorkshops(workshops);
      final reason = 'seed=$seed current=$currentId';

      expect(targets.any((w) => w.id == currentId), isFalse, reason: reason);
      expect(targets, selectable.where((w) => w.id != currentId).toList(),
          reason: reason);
      // Mất tối đa những xưởng trùng id hiện tại, không mất gì khác.
      final dropped = selectable.length - targets.length;
      expect(dropped,
          selectable.where((w) => w.id == currentId).length, reason: reason);
      expect(targets.isEmpty,
          selectable.every((w) => w.id == currentId), reason: reason);
    }
  });
}
