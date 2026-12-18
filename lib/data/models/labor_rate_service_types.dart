// Kiểu trả về của `LaborRateService.getHistory`: web khai `MachineRate[] | UserLaborRate[]`,
// nhánh nào tuỳ `LaborRateHistoryParams.kind`.

import 'labor_rate.dart';

sealed class LaborRateHistory {
  const LaborRateHistory();
}

/// Lịch sử đơn giá giờ máy (`kind: machine`).
final class MachineRateHistory extends LaborRateHistory {
  const MachineRateHistory(this.items);

  final List<MachineRate> items;
}

/// Lịch sử đơn giá giờ công của một tài khoản (`kind: user`).
final class UserLaborRateHistory extends LaborRateHistory {
  const UserLaborRateHistory(this.items);

  final List<UserLaborRate> items;
}
