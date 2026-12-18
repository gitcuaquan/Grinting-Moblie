import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/data/models/carrier_tracking.dart';
import 'package:gt_mobile/data/models/dashboard.dart';
import 'package:gt_mobile/data/models/production_sla.dart';
import 'package:gt_mobile/features/home/home_summary.dart';

/// Số đếm hay bằng 0 để phủ cả nhánh "bỏ mục rỗng".
int _count(Random r) => r.nextInt(3) == 0 ? 0 : r.nextInt(500);

ProductionSlaSummary _sla(Random r) {
  final levels = List.generate(5, (_) => _count(r));
  final late = levels.skip(1).fold(0, (a, b) => a + b);
  return ProductionSlaSummary(
    level0Count: levels[0],
    level1Count: levels[1],
    level2Count: levels[2],
    level3Count: levels[3],
    level4Count: levels[4],
    totalLateOrders: late,
    totalOpenOrders: late + levels[0],
  );
}

DashboardStockAlertSummary _stockSummary(Random r) =>
    DashboardStockAlertSummary(
      blanks: _count(r),
      orders: _count(r),
      items: _count(r),
    );

DashboardStockAlerts _stock(Random r) => DashboardStockAlerts(
  threshold: 1 + r.nextInt(10),
  outOfStock: _stockSummary(r),
  lowStock: _stockSummary(r),
  rows: const [],
  truncated: false,
);

SlowArrivalSummary _slow(Random r) => SlowArrivalSummary(
  thresholdDays: 1 + r.nextInt(20),
  total: _count(r),
  byCarrier: const [],
  byCountry: const [],
  oldestDays: r.nextBool() ? r.nextDouble() * 60 : null,
  unavailable: false,
);

DashboardKpis _kpis(Random r) => DashboardKpis(
  pendingItems: _count(r),
  pendingOrders: _count(r),
  unitsOnLine: _count(r),
  unitsRunning: _count(r),
  machinesRunning: _count(r),
  machinesTotal: _count(r),
  qcWaiting: _count(r),
  packReadyOrders: _count(r),
  gatheringOrders: _count(r),
  shipmentsUnsent: _count(r),
  slowOrders: _count(r),
  slowOrderDays: 1 + r.nextInt(30),
);

/// Việc tắc ngẫu nhiên: mỗi khoá xuất hiện tối đa một lần (như BE gom theo khoá).
DashboardAttention _attention(Random r) => DashboardAttention(
  stalledHours: 1 + r.nextInt(48).toDouble(),
  items: [
    for (final key in DashboardAttentionKey.values)
      if (r.nextBool())
        () {
          final count = _count(r);
          return DashboardAttentionItem(
            key: key,
            count: count,
            samples: [
              for (var k = 0; k < min(count, 3); k++)
                DashboardAttentionSample(id: '$k', label: 'L${r.nextInt(999)}'),
            ],
          );
        }(),
  ],
);

/// Khoá việc tắc được hiện trên Trang chủ → loại. `blank_shortage` (trùng ô hết tồn) và
/// `unknown` bị bỏ.
const _attentionKinds = {
  DashboardAttentionKey.missingDesign: HomeAlertKind.missingDesign,
  DashboardAttentionKey.stalledUnits: HomeAlertKind.stalledUnits,
  DashboardAttentionKey.qcFailed: HomeAlertKind.reworkWaiting,
  DashboardAttentionKey.materialNegative: HomeAlertKind.materialNegative,
  DashboardAttentionKey.draftDocuments: HomeAlertKind.draftDocuments,
  DashboardAttentionKey.productNoPosition: HomeAlertKind.productNoPosition,
};

T? _maybe<T>(Random r, T Function() make) => r.nextInt(4) == 0 ? null : make();

/// Mô hình: số chính của từng loại việc từ nguồn (null = nguồn không có / bằng 0).
Map<HomeAlertKind, int> _expectedCounts({
  DashboardKpis? kpis,
  ProductionSlaSummary? sla,
  DashboardStockAlerts? stock,
  SlowArrivalSummary? slow,
  DashboardAttention? attention,
}) {
  final all = <HomeAlertKind, int?>{
    for (final item in attention?.items ?? const <DashboardAttentionItem>[])
      ?_attentionKinds[item.key]: item.count,
    HomeAlertKind.lateProduction: sla?.totalLateOrders,
    HomeAlertKind.outOfStock: stock?.outOfStock.orders,
    HomeAlertKind.lowStock: stock?.lowStock.orders,
    HomeAlertKind.slowTracking: slow?.total,
    HomeAlertKind.staleOrders: kpis?.slowOrders,
  };
  return {
    for (final e in all.entries)
      if ((e.value ?? 0) > 0) e.key: e.value!,
  };
}

void main() {
  test('buildHomeAlerts: đúng tập việc khác 0, đúng số, không trùng loại', () {
    final r = Random(11);
    for (var i = 0; i < 2000; i++) {
      final kpis = _maybe(r, () => _kpis(r));
      final sla = _maybe(r, () => _sla(r));
      final stock = _maybe(r, () => _stock(r));
      final slow = _maybe(r, () => _slow(r));
      final attention = _maybe(r, () => _attention(r));
      final alerts = buildHomeAlerts(
        kpis: kpis,
        sla: sla,
        stock: stock,
        slowTracking: slow,
        attention: attention,
      );
      final expected = _expectedCounts(
        kpis: kpis,
        sla: sla,
        stock: stock,
        slow: slow,
        attention: attention,
      );
      expect(
        {for (final a in alerts) a.kind: a.count},
        expected,
        reason: 'i=$i',
      );
      expect(alerts.length, expected.length, reason: 'trùng loại, i=$i');
      expect(alerts.every((a) => a.count > 0), isTrue);
    }
  });

  test('buildHomeAlerts xếp: mức nặng trước, cùng mức thì số lớn trước', () {
    final r = Random(12);
    for (var i = 0; i < 2000; i++) {
      final alerts = buildHomeAlerts(
        kpis: _kpis(r),
        sla: _sla(r),
        stock: _stock(r),
        slowTracking: _slow(r),
        attention: _attention(r),
      );
      for (var k = 1; k < alerts.length; k++) {
        final a = alerts[k - 1], b = alerts[k];
        expect(
          a.severity.index > b.severity.index ||
              (a.severity == b.severity && a.count >= b.count),
          isTrue,
          reason: 'i=$i k=$k',
        );
      }
    }
  });

  test(
    'chậm SLA: mức nặng nhất ≥ 3 → danger, còn lại warning; kèm 4 mức đúng số',
    () {
      final r = Random(13);
      for (var i = 0; i < 2000; i++) {
        final sla = _sla(r);
        final counts = slaLevelCounts(sla);
        final top = slaTopLevel(sla);

        // slaTopLevel = mức cao nhất có đơn, theo định nghĩa trực tiếp.
        final expectedTop = [
          for (var l = 1; l <= 4; l++)
            if (counts[l - 1] > 0) l,
        ].fold<int?>(null, (m, l) => l);
        expect(top, expectedTop);

        final late = buildHomeAlerts(sla: sla)
            .where((a) => a.kind == HomeAlertKind.lateProduction)
            .toList();
        if (sla.totalLateOrders == 0) {
          expect(late, isEmpty);
        } else {
          expect(late.single.slaLevels, counts);
          expect(
            late.single.severity,
            (top ?? 0) >= 3 ? AlertSeverity.danger : AlertSeverity.warning,
          );
        }
      }
    },
  );

  test('slaBreakdown: một mức → "Mức l · tên", nhiều mức → số từng mức', () {
    final r = Random(16);
    for (var i = 0; i < 2000; i++) {
      final sla = _sla(r);
      final counts = slaLevelCounts(sla);
      final levels = [
        for (var l = 1; l <= 4; l++)
          if (counts[l - 1] > 0) l,
      ];
      final text = slaBreakdown(sla);
      if (levels.isEmpty) {
        expect(text, isEmpty);
      } else if (levels.length == 1) {
        final l = levels.single;
        expect(text, 'Mức $l · ${slaLevelNames[l - 1]}');
      } else {
        expect(text.split(' · '), [
          for (final l in levels) 'M$l ${counts[l - 1]}',
        ]);
      }
    }
  });

  test(
    'barFractions: cột lớn nhất = 1, tỉ lệ giữ nguyên, toàn 0 thì toàn 0',
    () {
      final r = Random(14);
      for (var i = 0; i < 2000; i++) {
        final values = List.generate(r.nextInt(10), (_) => _count(r));
        final f = barFractions(values);
        expect(f.length, values.length);
        if (values.isEmpty) continue;
        final max = values.reduce((a, b) => a > b ? a : b);
        for (var k = 0; k < values.length; k++) {
          expect(f[k], inInclusiveRange(0, 1));
          expect(f[k], closeTo(max == 0 ? 0 : values[k] / max, 1e-12));
        }
        if (max > 0) expect(f.reduce((a, b) => a > b ? a : b), 1);
      }
    },
  );

  test('weekdayShort khớp DateTime.weekday; chuỗi sai trả rỗng', () {
    final r = Random(15);
    for (var i = 0; i < 1000; i++) {
      final day = DateTime(
        2020 + r.nextInt(10),
        1,
        1,
      ).add(Duration(days: r.nextInt(3650)));
      final iso =
          '${day.year.toString().padLeft(4, '0')}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
      final label = weekdayShort(iso);
      if (day.weekday == DateTime.sunday) {
        expect(label, 'CN');
      } else {
        expect(label, 'T${day.weekday + 1}');
      }
    }
    expect(weekdayShort('x${r.nextInt(99)}'), isEmpty);
  });

  test('sampleSummary: tối đa N mẫu, phần dư thành +n, không mẫu thì rỗng', () {
    final r = Random(17);
    for (var i = 0; i < 2000; i++) {
      final labels = List.generate(r.nextInt(5), (k) => 'S$k');
      final total = labels.length + r.nextInt(20);
      final max = 1 + r.nextInt(3);
      final text = sampleSummary(labels, total, max: max);
      if (labels.isEmpty) {
        expect(text, isEmpty);
        continue;
      }
      final shown = labels.take(max).toList();
      final rest = total - shown.length;
      final parts = text.split(' +');
      expect(parts.first.split(', '), shown);
      expect(parts.length == 2 ? int.parse(parts[1]) : 0, rest);
    }
  });

  test('topShortages: chỉ hết tồn và thiếu > 0, xếp thiếu nhiều trước, tối đa limit', () {
    final r = Random(18);
    for (var i = 0; i < 1000; i++) {
      final rows = [
        for (var k = r.nextInt(12); k > 0; k--)
          DashboardStockAlertRow(
            productVariantId: 'v$k',
            name: 'P$k',
            available: r.nextInt(50) - 10,
            needed: r.nextInt(80),
            remaining: r.nextInt(20),
            shortage: _count(r),
            orders: r.nextInt(40),
            sampleOrders: const [],
            level: DashboardStockAlertLevel
                .values[r.nextInt(DashboardStockAlertLevel.values.length)],
            stockUrl: '',
          ),
      ];
      final stock = DashboardStockAlerts(
        threshold: 5,
        outOfStock: _stockSummary(r),
        lowStock: _stockSummary(r),
        rows: rows,
        truncated: false,
      );
      final limit = 1 + r.nextInt(6);
      final top = topShortages(stock, limit: limit);
      final eligible = rows
          .where(
            (x) => x.level == DashboardStockAlertLevel.out && x.shortage > 0,
          )
          .toList();

      expect(top.length, min(limit, eligible.length));
      expect(top.every(eligible.contains), isTrue);
      for (var k = 1; k < top.length; k++) {
        final a = top[k - 1], b = top[k];
        expect(
          a.shortage > b.shortage ||
              (a.shortage == b.shortage && a.orders >= b.orders),
          isTrue,
        );
      }
      // Không bỏ sót dòng nào nặng hơn dòng cuối đã chọn.
      if (top.isNotEmpty && top.length < eligible.length) {
        final last = top.last;
        final heavier = eligible.where(
          (x) => !top.contains(x) && x.shortage > last.shortage,
        );
        expect(heavier, isEmpty);
      }
    }
  });

  test(
    'onTimePercent: 0..100, khớp tỉ lệ mức 0 / tổng; không có đơn mở thì null',
    () {
      final r = Random(19);
      for (var i = 0; i < 2000; i++) {
        final sla = _sla(r);
        final p = onTimePercent(sla);
        if (sla.totalOpenOrders == 0) {
          expect(p, isNull);
          continue;
        }
        expect(p, inInclusiveRange(0, 100));
        final exact = sla.level0Count * 100 / sla.totalOpenOrders;
        expect((p! - exact).abs(), lessThanOrEqualTo(0.5));
        // Toàn bộ đúng hạn ⇔ 100%, không đơn nào đúng hạn ⇔ 0%.
        if (sla.totalLateOrders == 0) expect(p, 100);
        if (sla.level0Count == 0) expect(p, 0);
      }
    },
  );
}
