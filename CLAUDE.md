# CLAUDE.md

App Flutter `gt_mobile` (`com.lenful.grinting`), port từ web Nuxt ở `D:\Code\Grinting-FE-V2`. Quy ước lớp API: [docs/api-conventions.md](docs/api-conventions.md).

## Phạm vi làm việc

Chỉ viết code. Việc chạy app, build lên máy/emulator, chụp màn hình hay thao tác thử để người dùng tự làm, **trừ khi người dùng ra lệnh test**. Kiểm tra tĩnh (`flutter analyze`, sinh code `build_runner`) vẫn chạy được để code không lỗi.

## Quy tắc tải dữ liệu (shimmer)

Mọi màn / sheet / khối có gọi API — **cả lần tải đầu lẫn các lần tải lại** (đổi tab, đổi bộ lọc, tìm kiếm, kéo làm mới, chuyển xưởng…) — phải hiện **shimmer loading** (khung xương nhấp nháy) thay chỗ nội dung đang tải, dùng widget chung ở `lib/shared/widgets/shimmer.dart`.

- Trong lúc tải, nội dung cũ **không được bấm**: thay bằng shimmer, hoặc phủ shimmer + chặn chạm (`AbsorbPointer`). Mục đích là tránh bấm nhầm vào dữ liệu cũ/sắp đổi.
- Không dùng `CircularProgressIndicator`/`LinearProgressIndicator` trơn làm trạng thái tải chính.
- Tải thêm trang (cuộn vô hạn) thì shimmer vài hàng ở cuối danh sách.

## Quy tắc test

Áp dụng mỗi lần viết hoặc sửa code:

1. **Chỉ test phần vừa đụng tới.** Chỉ chạy và viết test cho các file vừa viết/sửa, cùng các file liên quan trực tiếp (file import nó, hoặc file nó import mà hành vi bị ảnh hưởng). Không chạy lại toàn bộ test suite khi không cần.
2. **Chỉ viết test động, cấm test cứng.** Dữ liệu đầu vào và kết quả mong đợi phải được sinh hoặc suy ra, không gõ cứng từng giá trị:
   - Sinh dữ liệu đầu vào (ngẫu nhiên có seed, lặp qua mọi giá trị enum, lặp qua các bảng case dựng bằng code).
   - Kiểm tra theo tính chất (round-trip `fromJson(toJson(x)) == x`, bất biến nghiệp vụ, quan hệ giữa đầu vào và đầu ra).
   - Không viết kiểu `expect(result, 42)` với một con số hay chuỗi chép tay.
3. **Chỉ test nghiệp vụ, không test UI.** Test model, service, logic tính toán và quy tắc nghiệp vụ. Không viết widget test, golden test hay test giao diện.
