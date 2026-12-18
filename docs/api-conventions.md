# Quy ước lớp API (port từ Grinting-FE-V2)

Lớp API của app mobile là bản port của web Nuxt ở `D:\Code\Grinting-FE-V2`. Web là nguồn sự thật cho contract: khi thêm hay sửa API, đối chiếu `app/services/*.service.ts`, `shared/types/*.ts` và `shared/schemas/*.schema.ts` bên web trước.

Mẫu hoàn chỉnh để chép theo: domain `category`.
- [lib/data/models/category.dart](../lib/data/models/category.dart)
- [lib/data/models/schemas/category_schema.dart](../lib/data/models/schemas/category_schema.dart)
- [lib/data/services/category_service.dart](../lib/data/services/category_service.dart)

## Cấu trúc thư mục

| Web | Mobile |
| --- | --- |
| `app/plugins/api.ts` (`$business`, `$local`) | `lib/core/api/api_client.dart` (`ApiClient`, `ApiTarget`) |
| `shared/types/api.ts` | `lib/core/api/api_types.dart` (envelope, `PaginatedData`, `Money`, `DownloadedFile`, `Decoders`) và `lib/data/models/api.dart` (`DateRangeParams`, `PaginationParams`, `SearchParams`) |
| `shared/types/<ten>.ts` | `lib/data/models/<ten_snake>.dart` |
| `shared/schemas/<ten>.schema.ts` | `lib/data/models/schemas/<ten_snake>_schema.dart` |
| type khai báo ngay trong `app/services/<ten>.service.ts` | `lib/data/models/<ten_snake>_service_types.dart` |
| `app/services/<ten>.service.ts` | `lib/data/services/<ten_snake>_service.dart` |
| `useServices()` | `lib/data/services/services.dart` |

Tên file: đổi kebab-case và camelCase của web sang snake_case. Ví dụ `carrierTracking.ts` thành `carrier_tracking.dart`, `order-import.ts` thành `order_import.dart`, `opsLog.ts` thành `ops_log.dart`.

Tên class giữ **đúng tên type bên TS**. Muốn dùng type của file khác, import theo đúng bảng trên. Để biết type nằm ở file nào bên web, tìm `export (interface|type) TenType` trong `shared/`.

## Model (json_serializable)

Dùng `json_serializable` + `json_annotation`, không dùng freezed. Mỗi file model có `part '<ten>.g.dart';`. Code sinh bằng:

```
dart run build_runner build
```

Tùy chọn chung nằm ở `build.yaml`: `explicit_to_json: true` và `include_if_null: false`.

**Model response** (dữ liệu BE trả về) dùng `@JsonSerializable()`, có cả `fromJson` lẫn `toJson`:

```dart
factory Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);
Map<String, dynamic> toJson() => _$CategoryToJson(this);
```

**Payload gửi lên và tham số query** (input của schema, `*Params`, `*Filter`) dùng `@JsonSerializable(createFactory: false)` và chỉ có `toJson`. Nếu một type vừa được nhận về vừa được gửi lên thì làm đủ cả hai chiều.

Mọi field đều `final` và constructor là `const`.

### Đổi kiểu

| TypeScript | Dart |
| --- | --- |
| `string` | `String` |
| ngày/giờ ISO (`createdAt`, `fromDate`…) | `String`, **không** dùng `DateTime`. Nghĩa của mốc phụ thuộc múi giờ xưởng, nên giữ nguyên chuỗi như web. |
| `Money` (tiền, chuỗi số nguyên) | `Money` (typedef `String`, import từ `api.dart`) |
| `number` là số nguyên (zod `.int()`, đếm, số lượng chiếc, `sortOrder`, `page`, chỉ số, phút) | `int` |
| `number` có thể lẻ (tỷ lệ, %, mét, kg, đơn giá không phải `Money`) | `double` |
| `number` không rõ | `num` |
| `boolean` | `bool` |
| `T[]` | `List<T>` |
| `Record<string, T>` | `Map<String, T>` |
| `unknown`, `any`, JSON tuỳ ý | `Object?` (hoặc `Map<String, dynamic>` nếu chắc là object) |
| `T \| null`, `x?: T` | `T?` |
| `type A = B` | `typedef A = B;` |
| `interface A extends B` | `class A extends B`, dùng `super.` params như `CategoryDetail` |
| `Omit<…>`, `Pick<…>`, `A & B` | class mới liệt kê đủ field |
| object lồng vô danh | class có tên, ghép từ tên cha và tên field, VD `OrderSummaryShipment` |

Field bắt buộc và không null dùng `required this.x`. Field null hoặc optional dùng `this.x`. Default của zod (`.default(0)`) thành default ở constructor (`this.sortOrder = 0`).

### Input có `null` mang nghĩa

Với payload gửi lên, `include_if_null: false` bỏ mọi field null, giống `undefined` bên web. Nếu schema/type cho phép gửi `null` **có chủ đích** (`.nullable()`, `x: T | null`, thường để xoá giá trị), đánh dấu field đó:

```dart
@JsonKey(includeIfNull: true)
final String? phone;
```

### Enum

Union chuỗi (`'a' | 'b'`) thành enum:

```dart
@JsonEnum(alwaysCreate: true)
enum OrderDifficultyLevel {
  normal,
  hard,
  @JsonValue('very_hard')
  veryHard,
  @JsonValue('__unknown__')
  unknown,
}
```

- Giá trị giống hệt một tên lowerCamel hợp lệ thì để nguyên. Còn lại đặt tên lowerCamel và gắn `@JsonValue('giá_trị_gốc')`.
- Enum **xuất hiện trong response** phải có thêm `unknown` cuối cùng (`@JsonValue('__unknown__')`). Mọi field response dùng enum đó phải khai `@JsonKey(unknownEnumValue: TenEnum.unknown)`, áp dụng cả với `List<TenEnum>`. Nhờ vậy, BE thêm giá trị mới thì app không crash khi parse.
- Enum chỉ dùng trong tham số gửi lên thì không cần `unknown`.
- Union quá rộng hoặc mở (mã quyền, mã lỗi, chuỗi tự do kèm vài gợi ý) giữ `String`, liệt kê giá trị đã biết trong doc comment.

### Union có phân biệt (discriminated union)

Ví dụ `{ type: 'meta', … } | { type: 'row', … }`: dùng `sealed class` với `factory TenUnion.fromJson(Map<String, dynamic> json)` viết tay, `switch` trên trường phân biệt. Mỗi nhánh là một class `@JsonSerializable()`. Gặp giá trị lạ thì trả một nhánh `Unknown…` giữ `Map` gốc, không throw.

### Comment

Giữ doc comment tiếng Việt của web thành `///`, gọn lại. Ưu tiên phần nói về nghiệp vụ, quyền, mã lỗi và đơn vị. Bỏ phần chỉ nói về Vue/Nuxt/TypeScript.

## Service

```dart
class CategoryService {
  const CategoryService(this._api);
  final ApiClient _api;

  Future<PaginatedData<Category>> search([CategorySearchParams? params]) {
    return _api.get(
      '/categories',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, Category.fromJson),
    );
  }
}
```

- Tên class là `<Ten>Service`, tên hàm **giữ nguyên như web**. Tham số tuỳ chọn duy nhất dùng `[X? params]`. Có nhiều tham số tuỳ chọn thì dùng named `{...}`.
- Service trả thẳng **phần `data`** đã giải mã, không trả envelope.
  - `ApiEnvelope<null>` thành `Future<void>`, bỏ `decode`.
  - Cần `message` của BE thì dùng `_api.requestEnvelope(...)`.
- `decode` nhận phần `data` (kiểu `Object?`). Dùng `Decoders.object(json, X.fromJson)`, `Decoders.list(json, X.fromJson)`, `Decoders.stringList(json)`, `PaginatedData.fromJson(json, X.fromJson)`. Kiểu nguyên thuỷ thì ép trực tiếp, VD `(json) => json as int`.
- Query: `query: params?.toJson()` hoặc một Map literal. `ApiClient` tự bỏ các khoá null. Mảng được gửi thành khoá lặp lại (`a=1&a=2`), giống ofetch.
- Body: `body: payload.toJson()` hoặc Map literal.
- `$local` (route ngoài `/api/v1`) dùng `target: ApiTarget.local`. Response không bọc envelope: `decode` nhận nguyên body.
- `responseType: 'blob'` hoặc `$fetch.raw` lấy blob dùng `_api.download(path, method: …, body: …, query: …)`, trả `Future<DownloadedFile>`.
- `responseType: 'stream'` (NDJSON) dùng `_api.ndjson(...)`, trả `Stream<Map<String, dynamic>>`. Nếu web có type cho từng dòng thì `.map(TenChunk.fromJson)`.
- `FormData`: tự dựng `FormData` của dio trong service. Tham số là field có kiểu rõ ràng, file dùng `MultipartFile` của dio. Khi web nhận nguyên `form: FormData` từ chỗ gọi, đọc chỗ gọi bên web để biết các field cần nhận.
- `AbortSignal` thành tham số named `CancelToken? cancelToken`.
- Header riêng (VD `Idempotency-Key`) truyền qua `headers: {...}`.
- `encodeURIComponent(x)` thành `Uri.encodeComponent(x)`. Chỉ encode ở những chỗ web có encode.
- Kiểu trả về khai vô danh ngay trong service (`ApiEnvelope<{ orders: …, created: number }>`) thành class có tên trong `lib/data/models/<ten>_service_types.dart`, đặt theo tên hàm, VD `ChooseCarrierResult`.

## Lỗi

Mọi lỗi được ném ra dưới dạng `ApiException`, gồm:
- `statusCode`: `null` khi không tới được server.
- `errorCode`: lấy từ header `X-Error-Code`, dùng để rẽ nhánh.
- `message`: để hiển thị.
- `requestId`.
- `data`: body lỗi.
- `fieldErrors`: lỗi theo từng ô.

Gặp 401 từ `/api/v1`, `ApiClient` xoá token và xưởng trong `SessionStore`, rồi gọi `onUnauthorized`.

## Cấu hình

Gốc API mặc định là `https://v2.grinting.com`. Muốn đổi thì truyền khi chạy hoặc build:

```
flutter run --dart-define=API_BASE_URL=https://staging.example.com
```
