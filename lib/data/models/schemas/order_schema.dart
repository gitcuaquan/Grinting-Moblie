// Port từ shared/schemas/order.schema.ts.
//
// Schema của **form tạo đơn tay**, không phải của payload gửi đi: form giữ thêm `key`,
// `productId` và `driverKind` để dựng giao diện, còn `CreateOrderInput` không có các trường đó.
// `toCreateOrderPayload` là chỗ duy nhất bóc chúng ra. Bỏ các hàm đổi trạng thái form của Vue
// (`applyItem*Change`, `changeDesignPrintPosition`) và các schema zod không có type xuất ra.

import 'package:json_annotation/json_annotation.dart';

import '../order.dart';
import '../technology.dart';

part 'order_schema.g.dart';

/// Trần độ dài `orderNumber` của BE (trước là 64, DTO mới nâng lên 128).
const int orderNumberMax = 128;

/// Mọi mã `orders.status` được nhận trong `OrderFilter.excludeStatuses` (cả bí danh
/// cancelled/delivered/refunded).
const List<String> orderStatusFilterValues = [
  'pending',
  'hold',
  'picked',
  'processing',
  'waiting_for_ship',
  'shipped',
  'completed',
  'delivered',
  'resend',
  'refund',
  'refunded',
  'cancel',
  'cancelled',
];

/// **Một phần tử = một vùng in**, không phải một tệp: mỗi vùng mang mockup cộng đúng một tệp
/// nạp máy.
@JsonSerializable()
class CreateOrderDesignForm {
  const CreateOrderDesignForm({
    required this.key,
    required this.printPosition,
    this.isPrintOversize,
    this.driverQty,
    required this.mockupImage,
    this.embroideryImage,
    this.designImage,
    this.stitchCount,
    this.colorCount,
    this.note,
  });

  factory CreateOrderDesignForm.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderDesignFormFromJson(json);

  /// Khoá render, sinh lúc thêm dòng — không đi vào payload.
  final String key;

  /// 1–64 ký tự.
  final String printPosition;

  /// Bỏ trống = kế thừa mặc định của cặp mặt hàng × vùng × công nghệ.
  final bool? isPrintOversize;

  /// Bỏ trống = để hệ thống tự đọc số mũi từ tệp thêu (nguồn `parsed`), đơn lúc đó **chưa
  /// tính đủ giá**. Có gõ tay thì nguồn là `manual`. Phải > 0.
  final double? driverQty;

  /// Bắt buộc có ảnh mockup.
  final String mockupImage;
  final String? embroideryImage;
  final String? designImage;

  /// Kế thừa từ cấu hình mặt hàng khi chọn mặt hàng; chỉ đi kèm dòng thêu.
  final int? stitchCount;
  final int? colorCount;

  /// Tối đa 2000 ký tự.
  final String? note;

  Map<String, dynamic> toJson() => _$CreateOrderDesignFormToJson(this);
}

/// Một dòng của form tạo đơn.
///
/// Luật kiểm: bắt buộc chọn `workflowId`; dòng có `driverKind = stitch_count` bắt buộc
/// `embroideryImage` ở mọi vùng, còn lại bắt buộc `designImage`.
@JsonSerializable()
class CreateOrderItemForm {
  const CreateOrderItemForm({
    required this.key,
    required this.productId,
    this.driverKind,
    required this.productVariantId,
    required this.technologyId,
    this.workflowId,
    required this.technology,
    required this.quantity,
    this.difficultyLevel,
    this.optionMaterialIds,
    this.itemNote,
    this.designNote,
    this.adminNote,
    required this.designs,
  });

  factory CreateOrderItemForm.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderItemFormFromJson(json);

  /// Khoá render — không đi vào payload.
  final String key;

  /// Chỉ để dựng ô chọn biến thể và vùng in — không đi vào payload.
  final String productId;

  /// Quyết định dòng này đòi tệp thêu hay tệp in — không đi vào payload.
  @JsonKey(unknownEnumValue: TechnologyDriverKind.unknown)
  final TechnologyDriverKind? driverKind;
  final String productVariantId;
  final String technologyId;
  final String? workflowId;

  /// **Mã** công nghệ (`EMB`…). BE từ chối nếu không khớp `technologyId`
  /// (`technology_mismatch`). Luôn đặt cả hai từ cùng một lựa chọn.
  final String technology;

  /// Số nguyên, ít nhất 1.
  final int quantity;
  @JsonKey(unknownEnumValue: OrderDifficultyLevel.unknown)
  final OrderDifficultyLevel? difficultyLevel;
  final List<String>? optionMaterialIds;
  final String? itemNote;
  final String? designNote;

  /// Chỉ nội bộ xưởng — không bao giờ hiện ở màn chuyền hay trạm máy.
  final String? adminNote;

  /// **Thứ tự khai là thứ tự chạy máy** — không sort lại ở bất kỳ đâu. Ít nhất một vùng.
  final List<CreateOrderDesignForm> designs;

  Map<String, dynamic> toJson() => _$CreateOrderItemFormToJson(this);
}

/// Form tạo đơn tay. Cũng dùng làm dạng lưu nháp.
@JsonSerializable()
class CreateOrderForm {
  const CreateOrderForm({
    required this.sellerId,
    required this.orderNumber,
    this.orderNote,
    this.shipName,
    this.shipPhone,
    required this.shipAddress1,
    this.shipAddress2,
    this.shipProvince,
    this.shipCity,
    this.shipCountryCode,
    this.shipPostalCode,
    this.shipEmail,
    required this.items,
  });

  factory CreateOrderForm.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderFormFromJson(json);

  final String sellerId;

  /// Bắt buộc, không rỗng sau trim, tối đa [orderNumberMax]; trùng cho cùng seller thì BE 409.
  final String orderNumber;

  /// Ghi chú đầu đơn — người nhận đơn và người đóng gói đọc.
  final String? orderNote;

  /// Tối đa 200.
  final String? shipName;

  /// Tối đa 32.
  final String? shipPhone;

  /// Bắt buộc, tối đa 300.
  final String shipAddress1;
  final String? shipAddress2;
  final String? shipProvince;
  final String? shipCity;

  /// Tối đa 8.
  final String? shipCountryCode;
  final String? shipPostalCode;

  /// Email hợp lệ hoặc chuỗi rỗng.
  final String? shipEmail;

  /// 1–500 dòng.
  final List<CreateOrderItemForm> items;

  Map<String, dynamic> toJson() => _$CreateOrderFormToJson(this);
}

/// Ô trống trong form là chuỗi rỗng; BE muốn thấy trường đó biến mất chứ không phải `''`.
String? _trimmed(String? value) {
  final text = value?.trim();
  return (text == null || text.isEmpty) ? null : text;
}

/// Bóc form thành payload: bỏ các trường chỉ dùng cho giao diện, dọn chuỗi rỗng, và **giữ
/// nguyên thứ tự** cả `items` lẫn `designs`.
///
/// `driverQtySource` suy từ dữ liệu: có ít nhất một vùng gõ số thì `manual`, không thì `parsed`.
CreateOrderInput toCreateOrderPayload(CreateOrderForm form) {
  return CreateOrderInput(
    sellerId: form.sellerId,
    orderNumber: _trimmed(form.orderNumber),
    orderNote: _trimmed(form.orderNote),
    shipName: _trimmed(form.shipName),
    shipPhone: _trimmed(form.shipPhone),
    shipAddress1: _trimmed(form.shipAddress1),
    shipAddress2: _trimmed(form.shipAddress2),
    shipProvince: _trimmed(form.shipProvince),
    shipCity: _trimmed(form.shipCity),
    shipCountryCode: _trimmed(form.shipCountryCode),
    shipPostalCode: _trimmed(form.shipPostalCode),
    shipEmail: _trimmed(form.shipEmail),
    items: [
      for (final item in form.items)
        CreateOrderItemInput(
          productVariantId: item.productVariantId,
          technologyId: item.technologyId,
          workflowId: item.workflowId,
          technology: item.technology,
          quantity: item.quantity,
          difficultyLevel: item.difficultyLevel,
          optionMaterialIds: (item.optionMaterialIds?.isNotEmpty ?? false)
              ? item.optionMaterialIds
              : null,
          driverQtySource: item.designs.any((d) => d.driverQty != null)
              ? DriverQtySource.manual
              : DriverQtySource.parsed,
          itemNote: _trimmed(item.itemNote),
          designNote: _trimmed(item.designNote),
          adminNote: _trimmed(item.adminNote),
          designs: [
            for (final design in item.designs)
              CreateOrderDesignInput(
                printPosition: design.printPosition,
                driverQty: design.driverQty,
                mockupImage: design.mockupImage,
                embroideryImage: design.embroideryImage,
                designImage: design.designImage,
                stitchCount: design.stitchCount,
                colorCount: design.colorCount,
                note: _trimmed(design.note),
                isPrintOversize: design.isPrintOversize,
              ),
          ],
        ),
    ],
  );
}

/// Giá trị Oversize đang có hiệu lực: lựa chọn tay của vùng thắng mặc định của cặp.
bool resolveDesignOversize(
  CreateOrderDesignForm design,
  bool? positionDefault,
) {
  return design.isPrintOversize ?? positionDefault ?? false;
}
