/// Nơi giữ access token và xưởng đang chọn, mà [ApiClient] đọc để gắn header.
///
/// Bên web là cookie (`useAuthToken`, `useCurrentFactory`). Trên mobile, bản cài đặt thật
/// nên lưu bền (secure storage); [InMemorySessionStore] chỉ giữ trong bộ nhớ.
abstract class SessionStore {
  String? get accessToken;
  set accessToken(String? value);

  /// Mã xưởng, gửi qua header `X-Workshop-Code`.
  String? get workshopCode;

  /// Id xưởng. Bên web dùng để gác màn hình; header chỉ cần [workshopCode].
  String? get workshopId;

  void setWorkshop({required String? id, required String? code});

  /// Xoá token **và** xưởng đang chọn. Token hết hạn thì lựa chọn xưởng cũng hết nghĩa:
  /// tài khoản đăng nhập lần sau có thể không còn quyền ở xưởng đó.
  void clear();
}

class InMemorySessionStore implements SessionStore {
  @override
  String? accessToken;

  @override
  String? workshopCode;

  @override
  String? workshopId;

  @override
  void setWorkshop({required String? id, required String? code}) {
    workshopId = id;
    workshopCode = code;
  }

  @override
  void clear() {
    accessToken = null;
    workshopId = null;
    workshopCode = null;
  }
}
