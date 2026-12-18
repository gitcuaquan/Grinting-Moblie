import '../../core/api/session_store.dart';
import '../../data/models/auth.dart';

/// Kết quả áp phiên đăng nhập.
class LoginOutcome {
  const LoginOutcome({required this.workshop});

  /// Xưởng được giữ lại từ lần trước, `null` nếu phải chọn lại.
  final Workshop? workshop;

  /// Mọi màn nghiệp vụ đều cần xưởng (middleware `require-factory` bên web chặn khi chưa
  /// có), nên không giữ được xưởng cũ là phải chọn — dù BE báo `isWorkshopSelectionRequired`
  /// hay không.
  bool get needsWorkshopSelection => workshop == null;
}

/// Áp phiên vừa đăng nhập vào [session]. Port từ `handleSubmit` của `app/pages/login.vue`.
///
/// Nhớ xưởng làm lần trước: người này vẫn thuộc xưởng đó và xưởng còn chạy thì vào thẳng,
/// không bắt chọn lại. Không thì xoá xưởng cũ để chọn mới.
LoginOutcome applyLoginSession(SessionStore session, VerifySessionData data) {
  session.accessToken = data.accessToken;

  final rememberedId = session.workshopId;
  Workshop? remembered;
  for (final workshop in data.workshops) {
    if (workshop.id == rememberedId &&
        workshop.status == WorkshopStatus.active) {
      remembered = workshop;
      break;
    }
  }

  session.setWorkshop(id: remembered?.id, code: remembered?.code);
  return LoginOutcome(workshop: remembered);
}

/// Xưởng chuyển sang được từ xưởng [currentId]: đang hoạt động và khác xưởng hiện tại.
/// Rỗng nghĩa là không có gì để chuyển.
List<Workshop> switchTargets(List<Workshop> workshops, String? currentId) =>
    selectableWorkshops(workshops)
        .where((workshop) => workshop.id != currentId)
        .toList();

/// Xưởng người dùng chọn được: chỉ xưởng đang hoạt động.
List<Workshop> selectableWorkshops(List<Workshop> workshops) => workshops
    .where((workshop) => workshop.status == WorkshopStatus.active)
    .toList();
