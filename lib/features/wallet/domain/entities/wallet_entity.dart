class WalletEntity {
  final int id;
  final String userId;
  final double balance;
  final double totalCommission;
  final double withdrawnAmount;
  final double frozenAmount;
  final double availableBalance;
  final DateTime createdAt;
  final DateTime updatedAt;

  WalletEntity({
    required this.id,
    required this.userId,
    required this.balance,
    required this.totalCommission,
    required this.withdrawnAmount,
    required this.frozenAmount,
    required this.availableBalance,
    required this.createdAt,
    required this.updatedAt,
  });
}

class CommissionRecordEntity {
  final String id;
  final String userId;
  final String orderId;
  final String productId;
  final double amount;
  final double rate;
  final String status;
  final DateTime? settledAt;
  final DateTime createdAt;

  CommissionRecordEntity({
    required this.id,
    required this.userId,
    required this.orderId,
    required this.productId,
    required this.amount,
    required this.rate,
    required this.status,
    this.settledAt,
    required this.createdAt,
  });
}

class CommissionListEntity {
  final List<CommissionRecordEntity> records;
  final int total;
  final int page;
  final int pageSize;
  final int totalPages;
  final bool hasMore;

  CommissionListEntity({
    required this.records,
    required this.total,
    required this.page,
    required this.pageSize,
    required this.totalPages,
    required this.hasMore,
  });
}

class WithdrawalRecordEntity {
  final String id;
  final String userId;
  final double amount;
  final String accountType;
  final String account;
  final String? accountName;
  final String status;
  final String? remark;
  final DateTime? processedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  WithdrawalRecordEntity({
    required this.id,
    required this.userId,
    required this.amount,
    required this.accountType,
    required this.account,
    this.accountName,
    required this.status,
    this.remark,
    this.processedAt,
    required this.createdAt,
    required this.updatedAt,
  });
}

class WithdrawalListEntity {
  final List<WithdrawalRecordEntity> withdrawals;
  final int total;
  final int page;
  final int pageSize;
  final int totalPages;
  final bool hasMore;

  WithdrawalListEntity({
    required this.withdrawals,
    required this.total,
    required this.page,
    required this.pageSize,
    required this.totalPages,
    required this.hasMore,
  });
}

class GmvTrendPointEntity {
  final String date;
  final double gmv;
  final int orders;

  GmvTrendPointEntity({
    required this.date,
    required this.gmv,
    required this.orders,
  });
}

class GmvTrendEntity {
  final String period;
  final double totalGmv;
  final List<GmvTrendPointEntity> trend;

  GmvTrendEntity({
    required this.period,
    required this.totalGmv,
    required this.trend,
  });
}