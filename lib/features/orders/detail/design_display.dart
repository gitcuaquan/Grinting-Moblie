/// Chuẩn bị file thiết kế của một dòng hàng để hiện thành dải ảnh. Hàm thuần, test được.
library;

import '../../../data/models/design.dart' show DesignType, StitchSource;

/// Tên vùng in tiếng Việt, port `POSITION_LABELS` (`shared/utils/cost.ts`). Khoá đã bỏ ký
/// tự không phải chữ và viết hoa, để `LeftChest`, `LEFT_CHEST`, `left-chest` cùng một khoá.
const _positionLabels = {
  'FRONT': 'Mặt trước',
  'BACK': 'Mặt sau',
  'LEFTCHEST': 'Ngực trái',
  'RIGHTCHEST': 'Ngực phải',
  'LEFTSLEEVE': 'Tay trái',
  'RIGHTSLEEVE': 'Tay phải',
};

/// Tên vùng in. Vùng chưa có tên tiếng Việt thì tách PascalCase/snake_case thành chữ
/// thường có cách (`NeckLabel` → `Neck Label`), không trả mã thô khó đọc.
String printPositionLabel(String position) {
  final key = position.replaceAll(RegExp('[^A-Za-z]'), '').toUpperCase();
  final known = _positionLabels[key];
  if (known != null) return known;
  final words = position
      .replaceAll(RegExp('[_-]+'), ' ')
      .replaceAllMapped(RegExp('([a-z0-9])([A-Z])'), (m) => '${m[1]} ${m[2]}')
      .trim()
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .map((w) => w[0].toUpperCase() + w.substring(1).toLowerCase());
  return words.join(' ');
}

/// Tên loại file thiết kế.
String designTypeLabel(DesignType type) => switch (type) {
  DesignType.mockup => 'Mockup',
  DesignType.design => 'Thiết kế',
  DesignType.embroidery => 'File thêu',
  DesignType.unknown => 'File',
};

/// Tên loại file ngắn, ghi đè trên ảnh nhỏ.
String designTypeShortLabel(DesignType type) => switch (type) {
  DesignType.mockup => 'Mockup',
  DesignType.design => 'In',
  DesignType.embroidery => 'Thêu',
  DesignType.unknown => 'File',
};

const _imageExts = {'png', 'jpg', 'jpeg', 'webp', 'gif', 'bmp'};

/// Đuôi file viết thường, lấy từ `fileExt` hoặc từ đường dẫn (bỏ query/fragment).
/// `null` khi không đoán được.
String? designFileExt(String url, String? fileExt) {
  final declared = fileExt
      ?.trim()
      .replaceFirst(RegExp(r'^\.'), '')
      .toLowerCase();
  if (declared != null && declared.isNotEmpty) return declared;
  final path = url.split(RegExp('[?#]')).first;
  final name = path.split('/').last;
  final dot = name.lastIndexOf('.');
  if (dot <= 0 || dot == name.length - 1) return null;
  return name.substring(dot + 1).toLowerCase();
}

/// Đầu vào của một file thiết kế (tách khỏi model để test không cần dựng `DesignFile`).
typedef DesignInput = ({
  DesignType type,
  String position,
  String url,
  String? thumbUrl,
  String? operatorPreviewUrl,
  String? fileExt,
  int? stitchCount,
  int? colorCount,
  StitchSource? stitchSource,
  String? note,
});

/// Một ô trong dải thiết kế.
class DesignTile {
  const DesignTile({
    required this.type,
    required this.position,
    required this.fullUrl,
    required this.previewUrl,
    required this.ext,
    this.stitchCount,
    this.colorCount,
    this.stitchSource,
    this.note,
  });

  final DesignType type;
  final String position;

  /// Link file gốc (mở/sao chép).
  final String fullUrl;

  /// Ảnh hiện trong ô và khi phóng to; `null` = file không xem được (VD .DST) → hiện đuôi.
  final String? previewUrl;

  /// Đuôi file viết thường, `null` nếu không rõ.
  final String? ext;
  final int? stitchCount;
  final int? colorCount;
  final StitchSource? stitchSource;
  final String? note;

  /// Ảnh phóng to: file gốc nếu là ảnh, không thì ảnh xem trước.
  String? get zoomUrl => _imageExts.contains(ext) ? fullUrl : previewUrl;
}

/// Thứ tự loại: mockup để nhận diện trước, rồi thiết kế, rồi file thêu.
const _typeOrder = [
  DesignType.mockup,
  DesignType.design,
  DesignType.embroidery,
  DesignType.unknown,
];

/// Dựng dải ô từ file thiết kế: bỏ file không có link, sắp theo loại rồi giữ nguyên thứ tự
/// gốc trong cùng loại (đó là thứ tự vùng in người khai đơn xếp).
List<DesignTile> designTiles(List<DesignInput> designs) {
  String? usable(String? s) => s == null || s.trim().isEmpty ? null : s.trim();

  final tiles = <(int, int, DesignTile)>[];
  for (var i = 0; i < designs.length; i++) {
    final d = designs[i];
    final url = usable(d.url);
    if (url == null) continue;
    final ext = designFileExt(url, d.fileExt);
    final isImage = _imageExts.contains(ext);
    final preview =
        usable(d.thumbUrl) ??
        (isImage ? url : null) ??
        usable(d.operatorPreviewUrl);
    tiles.add((
      _typeOrder.indexOf(d.type),
      i,
      DesignTile(
        type: d.type,
        position: d.position,
        fullUrl: url,
        previewUrl: preview,
        ext: ext,
        stitchCount: d.stitchCount,
        colorCount: d.colorCount,
        stitchSource: d.stitchSource,
        note: usable(d.note),
      ),
    ));
  }
  tiles.sort((a, b) => a.$1 != b.$1 ? a.$1 - b.$1 : a.$2 - b.$2);
  return [for (final t in tiles) t.$3];
}

/// Các file của cùng một vùng in, kèm số mũi / số màu của vùng.
class DesignGroup {
  const DesignGroup({
    required this.position,
    required this.tiles,
    this.stitchCount,
    this.colorCount,
    this.stitchSource,
  });

  final String position;
  final List<DesignTile> tiles;

  /// Số mũi thêu của vùng; `null` = vùng không thêu hoặc chưa có số.
  final int? stitchCount;

  /// Số màu chỉ (hoặc số màu in); `null` = chưa có số.
  final int? colorCount;

  /// Nguồn của [stitchCount] (đọc từ file hay gõ tay).
  final StitchSource? stitchSource;
}

/// Gom ô theo vùng in, giữ thứ tự xuất hiện đầu tiên của vùng và thứ tự ô trong vùng.
/// Số mũi / số màu lấy từ file **thêu** của vùng trước (đó là nơi máy đọc số), không có thì
/// từ file đầu tiên có số.
List<DesignGroup> groupDesignsByPosition(List<DesignTile> tiles) {
  final byPosition = <String, List<DesignTile>>{};
  for (final t in tiles) {
    byPosition.putIfAbsent(t.position, () => []).add(t);
  }

  T? pick<T>(List<DesignTile> group, T? Function(DesignTile) read) {
    for (final t in group.where((t) => t.type == DesignType.embroidery)) {
      final v = read(t);
      if (v != null) return v;
    }
    for (final t in group) {
      final v = read(t);
      if (v != null) return v;
    }
    return null;
  }

  return [
    for (final MapEntry(key: position, value: group) in byPosition.entries)
      DesignGroup(
        position: position,
        tiles: group,
        stitchCount: pick(group, (t) => t.stitchCount),
        colorCount: pick(group, (t) => t.colorCount),
        // Nguồn đi cùng file đã cho số mũi, không lấy lẫn từ file khác.
        stitchSource: pick(
          group,
          (t) => t.stitchCount == null ? null : t.stitchSource,
        ),
      ),
  ];
}

/// Số nguyên có dấu chấm ngăn hàng nghìn kiểu Việt: `12345` → `12.345`.
String formatThousands(int value) {
  final digits = value.abs().toString();
  final buffer = StringBuffer(value < 0 ? '-' : '');
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}
