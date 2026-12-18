// Port từ shared/types/design.ts.

import 'package:json_annotation/json_annotation.dart';

import 'gangsheet.dart';

part 'design.g.dart';

/// Trần kích thước tệp gửi lên đường đọc số mũi (32MB).
const int designParseMaxBytes = 32 * 1024 * 1024;

/// `mockup` để nhìn, `design` là ảnh thiết kế, `embroidery` là file nguồn cho máy thêu.
@JsonEnum(alwaysCreate: true)
enum DesignType {
  mockup,
  design,
  embroidery,
  @JsonValue('__unknown__')
  unknown,
}

/// Số mũi do máy đọc từ .DST/.PES, hay do người gõ tay (.EMB của Wilcom không đọc được).
@JsonEnum(alwaysCreate: true)
enum StitchSource {
  parsed,
  manual,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class DesignFile {
  const DesignFile({
    required this.id,
    required this.orderItemId,
    required this.designType,
    required this.printPosition,
    required this.url,
    this.thumbUrl,
    this.operatorPreviewUrl,
    this.fileExt,
    this.stitchCount,
    this.colorCount,
    this.stitchSource,
    this.note,
    required this.isPrintOversize,
    required this.isRedesignManual,
    required this.isRedesignSpecial,
    required this.isRedesignCustomSize,
    this.gangsheetWidthIn,
    this.gangsheetHeightIn,
    this.gangsheetUrl,
    this.gangsheetPrintUrl,
    this.gangsheetSizeBytes,
    this.gangsheetGeneratedAt,
    this.gangsheetRenderStatus,
    this.gangsheetRenderError,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DesignFile.fromJson(Map<String, dynamic> json) =>
      _$DesignFileFromJson(json);

  final String id;
  final String orderItemId;
  @JsonKey(unknownEnumValue: DesignType.unknown)
  final DesignType designType;
  final String printPosition;
  final String url;
  final String? thumbUrl;

  /// Ảnh chụp design tham chiếu, không phải file sản xuất.
  final String? operatorPreviewUrl;
  final String? fileExt;
  final int? stitchCount;
  final int? colorCount;

  /// `null` = chưa có số.
  @JsonKey(unknownEnumValue: StitchSource.unknown)
  final StitchSource? stitchSource;

  /// Ghi chú cho riêng ảnh này ở riêng vị trí in này — người đứng máy đọc ngay tại vùng
  /// đang căng khung. Khác `item.designNote` (dặn cho cả dòng) và `item.adminNote` (nội bộ).
  final String? note;

  /// In oversize (khung lớn hơn).
  final bool isPrintOversize;

  /// Redesign bằng tay → renderer tự động phải BỎ QUA (không tự dựng GangSheet đè).
  final bool isRedesignManual;

  /// Redesign đặc biệt (chỉ xét bên trong nhánh oversize).
  final bool isRedesignSpecial;

  /// Redesign theo kích thước cụ thể (inch) — chỉ hồ sơ `california` cho phép thắng ma trận
  /// size.
  final bool isRedesignCustomSize;

  /// Kích thước custom theo inch. `null` = không custom.
  final double? gangsheetWidthIn;
  final double? gangsheetHeightIn;

  /// File production PNG đã dựng. `null` = chưa dựng.
  final String? gangsheetUrl;

  /// File máy (vd .ARXP) khi công nghệ/xưởng cần.
  final String? gangsheetPrintUrl;

  /// Dung lượng byte của artifact đã dựng.
  final int? gangsheetSizeBytes;

  /// Thời điểm dựng artifact gần nhất.
  final String? gangsheetGeneratedAt;

  /// Mức sẵn sàng GangSheet (cùng nguồn cổng Pick / Xuất phôi), chỉ có trong order detail;
  /// `null` nếu không phải ảnh thiết kế.
  @JsonKey(unknownEnumValue: GangSheetReadinessStatus.unknown)
  final GangSheetReadinessStatus? gangsheetRenderStatus;

  /// Lỗi của job render hiện hành nếu thất bại.
  final String? gangsheetRenderError;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$DesignFileToJson(this);
}

/// Tệp **không** đi qua API: client tải thẳng lên S3 rồi gửi đường dẫn về. Số gửi kèm ở đây
/// luôn được ghi nhận là nhập tay, và `stitchCount`/`colorCount` chỉ nhận cho file thêu
/// (422 `stitch_on_non_embroidery` nếu kèm vào mockup hay file thiết kế).
@JsonSerializable(createFactory: false)
class CreateDesignInput {
  const CreateDesignInput({
    required this.designType,
    required this.printPosition,
    required this.url,
    this.thumbUrl,
    this.fileExt,
    this.stitchCount,
    this.colorCount,
    this.note,
    this.isPrintOversize,
    this.isRedesignManual,
    this.isRedesignSpecial,
    this.isRedesignCustomSize,
    this.gangsheetWidthIn,
    this.gangsheetHeightIn,
  });

  final DesignType designType;
  final String printPosition;
  final String url;
  final String? thumbUrl;
  final String? fileExt;

  /// Số nguyên ≥ 1.
  final int? stitchCount;

  /// Số nguyên ≥ 1.
  final int? colorCount;
  final String? note;

  // Cờ oversize/redesign/custom-size theo vùng in. Bỏ trống = mặc định.
  final bool? isPrintOversize;
  final bool? isRedesignManual;
  final bool? isRedesignSpecial;
  final bool? isRedesignCustomSize;

  /// Inch, > 0.
  final double? gangsheetWidthIn;
  final double? gangsheetHeightIn;

  Map<String, dynamic> toJson() => _$CreateDesignInputToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum EmbroideryFormat {
  @JsonValue('Dst')
  dst,
  @JsonValue('Pes')
  pes,
  @JsonValue('Emb')
  emb,
  @JsonValue('Unknown')
  unknownFormat,
  @JsonValue('__unknown__')
  unknown,
}

/// Kết quả đọc số mũi từ tệp. BE trả **200 kể cả khi không đọc được số nào** — phải nhìn
/// `applied`, đừng nhìn mã HTTP.
///
/// `applied = false` khi: tệp là .EMB, header .DST/.PES hỏng, hoặc bản ghi đang giữ số gõ
/// tay — số của người khai không bao giờ bị máy đè. Cả ba rơi về đường gõ tay.
@JsonSerializable()
class ParseStitchResult {
  const ParseStitchResult({
    required this.format,
    this.stitchCount,
    this.colorCount,
    required this.applied,
    this.design,
  });

  factory ParseStitchResult.fromJson(Map<String, dynamic> json) =>
      _$ParseStitchResultFromJson(json);

  @JsonKey(unknownEnumValue: EmbroideryFormat.unknown)
  final EmbroideryFormat format;
  final int? stitchCount;
  final int? colorCount;
  final bool applied;
  final DesignFile? design;

  Map<String, dynamic> toJson() => _$ParseStitchResultToJson(this);
}

/// Số đọc được từ tệp thêu **chưa gắn vào đơn nào**. `null` là không đọc được — `note` nói lý
/// do, form để trống cho người khai gõ tay.
@JsonSerializable()
class ParsedEmbroideryFile {
  const ParsedEmbroideryFile({
    required this.format,
    this.stitchCount,
    this.colorCount,
    this.note,
  });

  factory ParsedEmbroideryFile.fromJson(Map<String, dynamic> json) =>
      _$ParsedEmbroideryFileFromJson(json);

  @JsonKey(unknownEnumValue: EmbroideryFormat.unknown)
  final EmbroideryFormat format;
  final int? stitchCount;
  final int? colorCount;
  final String? note;

  Map<String, dynamic> toJson() => _$ParsedEmbroideryFileToJson(this);
}

/// Cả hai bắt buộc; số nhập ở đây thắng mọi lần đọc máy về sau.
@JsonSerializable(createFactory: false)
class SetStitchCountInput {
  const SetStitchCountInput({
    required this.stitchCount,
    required this.colorCount,
    this.confirmOutOfNorm,
  });

  /// 1..5.000.000.
  final int stitchCount;

  /// 1..999.
  final int colorCount;

  /// Xác nhận ghi số mũi NGOÀI khoảng định mức. BE đòi quyền `Order.Stitch.Override` khi cờ
  /// này `true`.
  final bool? confirmOutOfNorm;

  Map<String, dynamic> toJson() => _$SetStitchCountInputToJson(this);
}

/// Một file thêu của đơn còn thiếu số mũi hoặc số màu. Danh sách rỗng nghĩa là đơn qua được
/// cửa số mũi — đây chỉ là cảnh báo, cửa chặn thật nằm ở bước xuất phôi.
@JsonSerializable()
class StitchGap {
  const StitchGap({
    required this.designId,
    required this.orderItemId,
    required this.printPosition,
    this.fileExt,
    this.stitchCount,
    this.colorCount,
  });

  factory StitchGap.fromJson(Map<String, dynamic> json) =>
      _$StitchGapFromJson(json);

  final String designId;
  final String orderItemId;
  final String printPosition;
  final String? fileExt;
  final int? stitchCount;
  final int? colorCount;

  Map<String, dynamic> toJson() => _$StitchGapToJson(this);
}
