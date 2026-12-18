import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/data/models/design.dart';
import 'package:gt_mobile/features/orders/detail/design_display.dart';

const _cases = 1000;
const _imageExts = ['png', 'jpg', 'jpeg', 'webp', 'gif', 'bmp'];
const _otherExts = ['dst', 'pes', 'emb', 'pdf', 'ai', 'zip'];

String _word(Random r, [String chars = 'abcdefghijklmnopqrstuvwxyz0123456789']) =>
    List.generate(1 + r.nextInt(8), (_) => chars[r.nextInt(chars.length)]).join();

String _ext(Random r) => r.nextBool()
    ? _imageExts[r.nextInt(_imageExts.length)]
    : _otherExts[r.nextInt(_otherExts.length)];

/// Biến đuôi thành chữ hoa/thường lẫn lộn.
String _mixCase(Random r, String s) =>
    s.split('').map((c) => r.nextBool() ? c.toUpperCase() : c).join();

String _url(Random r, String ext) {
  final query = r.nextBool() ? '?v=${r.nextInt(99)}&x=a.b' : '';
  final frag = r.nextInt(4) == 0 ? '#p${r.nextInt(9)}' : '';
  return 'https://cdn.example.com/${_word(r)}/${_word(r)}.${_mixCase(r, ext)}$query$frag';
}

typedef _Design = DesignInput;

_Design _design(Random r) {
  final ext = _ext(r);
  return (
    type: DesignType.values[r.nextInt(DesignType.values.length)],
    position: 'P${r.nextInt(5)}',
    // Thỉnh thoảng không có link → phải bị bỏ.
    url: r.nextInt(8) == 0 ? (r.nextBool() ? '' : '  ') : _url(r, ext),
    thumbUrl: r.nextInt(3) == 0 ? _url(r, 'jpg') : null,
    operatorPreviewUrl: r.nextInt(3) == 0 ? _url(r, 'png') : null,
    fileExt: r.nextInt(3) == 0 ? (r.nextBool() ? '.$ext' : ext.toUpperCase()) : null,
    stitchCount: r.nextBool() ? r.nextInt(50000) : null,
    colorCount: r.nextBool() ? 1 + r.nextInt(15) : null,
    stitchSource: r.nextBool()
        ? StitchSource.values[r.nextInt(StitchSource.values.length)]
        : null,
    note: r.nextBool() ? ' ${_word(r)} ' : null,
  );
}

/// Giá trị của nhóm theo quy tắc: file thêu có số trước, không có thì file đầu tiên có số.
T? _expectedPick<T>(List<DesignTile> group, T? Function(DesignTile) read) {
  final ordered = [
    ...group.where((t) => t.type == DesignType.embroidery),
    ...group,
  ];
  for (final t in ordered) {
    final v = read(t);
    if (v != null) return v;
  }
  return null;
}

void main() {
  test('gom theo vùng: đủ ô, không trùng vùng, giữ thứ tự; số mũi/màu theo đúng quy tắc', () {
    final r = Random(10);
    for (var i = 0; i < _cases; i++) {
      final tiles = designTiles(List.generate(r.nextInt(10), (_) => _design(r)));
      final groups = groupDesignsByPosition(tiles);
      final reason = 'i=$i';

      // Không mất, không thêm ô; mỗi vùng đúng một nhóm.
      expect(groups.expand((g) => g.tiles).length, tiles.length, reason: reason);
      expect(groups.map((g) => g.position).toSet().length, groups.length,
          reason: reason);
      // Thứ tự nhóm = thứ tự vùng xuất hiện lần đầu; trong nhóm giữ thứ tự ô gốc.
      final firstSeen = <String>[];
      for (final t in tiles) {
        if (!firstSeen.contains(t.position)) firstSeen.add(t.position);
      }
      expect(groups.map((g) => g.position).toList(), firstSeen, reason: reason);

      for (final g in groups) {
        expect(g.tiles, tiles.where((t) => t.position == g.position).toList(),
            reason: reason);
        expect(g.stitchCount, _expectedPick(g.tiles, (t) => t.stitchCount),
            reason: reason);
        expect(g.colorCount, _expectedPick(g.tiles, (t) => t.colorCount),
            reason: reason);
        // Nguồn đi cùng đúng file đã cho số mũi.
        expect(
          g.stitchSource,
          _expectedPick(g.tiles, (t) => t.stitchCount == null ? null : t.stitchSource),
          reason: reason,
        );
        if (g.stitchCount == null) expect(g.stitchSource, isNull, reason: reason);
      }
    }
  });

  test('formatThousands: bỏ dấu chấm ra lại số gốc, mỗi nhóm sau dấu chấm đủ 3 chữ số', () {
    final r = Random(11);
    for (var i = 0; i < _cases; i++) {
      final n = (r.nextBool() ? 1 : -1) * r.nextInt(1 << 31);
      final text = formatThousands(n);
      expect(int.parse(text.replaceAll('.', '')), n, reason: text);
      final groups = text.replaceFirst('-', '').split('.');
      expect(groups.first.length, inInclusiveRange(1, 3), reason: text);
      for (final g in groups.skip(1)) {
        expect(g.length, 3, reason: text);
      }
    }
  });

  test('vùng in quen: mọi cách viết (PascalCase, SNAKE, gạch ngang) ra cùng một tên', () {
    const known = ['Front', 'Back', 'LeftChest', 'RightChest', 'LeftSleeve', 'RightSleeve'];
    final r = Random(1);
    final labels = <String>{};
    for (final pos in known) {
      final label = printPositionLabel(pos);
      labels.add(label);
      final words = pos.split(RegExp('(?=[A-Z])'));
      for (var i = 0; i < 50; i++) {
        final sep = ['_', '-', ''][r.nextInt(3)];
        final variant = _mixCase(r, words.join(sep));
        expect(printPositionLabel(variant), label, reason: variant);
      }
    }
    expect(labels.length, known.length, reason: 'hai vùng trùng tên');
  });

  test('vùng in lạ: tách từ, mỗi từ viết hoa chữ đầu, không còn _ hay -', () {
    final r = Random(2);
    const upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    const lower = 'abcdefghijklmnopqrstuvwxyz';
    for (var i = 0; i < _cases; i++) {
      // Từ ghép PascalCase ngẫu nhiên, tránh trùng tên vùng quen.
      final words = List.generate(
        1 + r.nextInt(3),
        (_) => upper[r.nextInt(26)] + _word(r, lower),
      );
      final input = 'Zz${words.join()}';
      final label = printPositionLabel(input);
      expect(label.contains(RegExp('[_-]')), isFalse, reason: label);
      for (final w in label.split(' ')) {
        expect(w[0], w[0].toUpperCase(), reason: label);
        expect(w.substring(1), w.substring(1).toLowerCase(), reason: label);
      }
      // Bỏ khoảng trắng và so không phân biệt hoa thường thì ra lại đầu vào.
      expect(label.replaceAll(' ', '').toLowerCase(), input.toLowerCase());
    }
  });

  test('tên loại file: mỗi loại một tên, không trùng', () {
    final labels = DesignType.values.map(designTypeLabel).toSet();
    expect(labels.length, DesignType.values.length);
  });

  test('đuôi file: ưu tiên fileExt, không thì lấy từ link (bỏ query/fragment), viết thường', () {
    final r = Random(3);
    for (var i = 0; i < _cases; i++) {
      final ext = _ext(r);
      final url = _url(r, ext);
      expect(designFileExt(url, null), ext, reason: url);
      final declared = _ext(r);
      expect(designFileExt(url, r.nextBool() ? '.$declared' : _mixCase(r, declared)),
          declared);
      // Link không có đuôi → null.
      expect(designFileExt('https://x.com/${_word(r)}?a=b.c', null), isNull);
    }
  });

  test('dải thiết kế: bỏ file không link, sắp mockup → thiết kế → thêu, giữ thứ tự trong loại', () {
    final r = Random(4);
    const order = [DesignType.mockup, DesignType.design, DesignType.embroidery, DesignType.unknown];
    for (var i = 0; i < _cases; i++) {
      final input = List.generate(r.nextInt(8), (_) => _design(r));
      final tiles = designTiles(input);
      final kept = input.where((d) => d.url.trim().isNotEmpty).toList();
      final reason = 'i=$i';

      expect(tiles.length, kept.length, reason: reason);
      // Sắp ổn định theo loại: so với sắp chuẩn của Dart trên chỉ số gốc.
      final expected = [
        for (final t in order) ...kept.where((d) => d.type == t),
      ];
      expect([for (final t in tiles) t.fullUrl], [for (final d in expected) d.url.trim()],
          reason: reason);

      for (var k = 0; k < tiles.length; k++) {
        final t = tiles[k], d = expected[k];
        expect(t.type, d.type, reason: reason);
        expect(t.position, d.position, reason: reason);
        expect(t.stitchCount, d.stitchCount, reason: reason);
        expect(t.note, d.note?.trim(), reason: reason);

        final isImage = _imageExts.contains(t.ext);
        // Ảnh xem trước: thumb > chính file nếu là ảnh > ảnh chụp tham chiếu.
        final preview = d.thumbUrl ?? (isImage ? t.fullUrl : null) ?? d.operatorPreviewUrl;
        expect(t.previewUrl, preview, reason: reason);
        // Phóng to: file gốc nếu là ảnh, không thì ảnh xem trước.
        expect(t.zoomUrl, isImage ? t.fullUrl : preview, reason: reason);
      }
    }
  });
}
