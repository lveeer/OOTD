import 'package:json_annotation/json_annotation.dart';

part 'wallet_models.g.dart';

/// 钱包信息
@JsonSerializable()
class Wallet {
  final int id;
  final String user_id;
  final double balance;
  final double total_commission;
  final double withdrawn_amount;
  final double frozen_amount;
  final double available_balance;
  final String created_at;
  final String updated_at;

  Wallet({
    required this.id,
    required this.user_id,
    required this.balance,
    required this.total_commission,
    required this.withdrawn_amount,
    required this.frozen_amount,
    required this.available_balance,
    required this.created_at,
    required this.updated_at,
  });

  factory Wallet.fromJson(Map<String, dynamic> json) => _$WalletFromJson(json);

  Map<String, dynamic> toJson() => _$WalletToJson(this);
}

/// 佣金记录
@JsonSerializable()
class CommissionRecord {
  final String id;
  final String user_id;
  final String order_id;
  final String product_id;
  final double amount;
  final double rate;
  final String status;
  final String? settled_at;
  final String created_at;

  CommissionRecord({
    required this.id,
    required this.user_id,
    required this.order_id,
    required this.product_id,
    required this.amount,
    required this.rate,
    required this.status,
    this.settled_at,
    required this.created_at,
  });

  factory CommissionRecord.fromJson(Map<String, dynamic> json) =>
      _$CommissionRecordFromJson(json);

  Map<String, dynamic> toJson() => _$CommissionRecordToJson(this);
}

/// 申请提现请求
@JsonSerializable()
class WithdrawRequest {
  final double amount;
  final String account_type;
  final String account;
  final String? account_name;
  final String? remark;

  WithdrawRequest({
    required this.amount,
    required this.account_type,
    required this.account,
    this.account_name,
    this.remark,
  });

  factory WithdrawRequest.fromJson(Map<String, dynamic> json) =>
      _$WithdrawRequestFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawRequestToJson(this);
}

/// 提现记录
@JsonSerializable()
class WithdrawalRecord {
  final String id;
  final String user_id;
  final double amount;
  final String account_type;
  final String account;
  final String? account_name;
  final String status;
  final String? remark;
  final String? processed_at;
  final String created_at;
  final String updated_at;

  WithdrawalRecord({
    required this.id,
    required this.user_id,
    required this.amount,
    required this.account_type,
    required this.account,
    this.account_name,
    required this.status,
    this.remark,
    this.processed_at,
    required this.created_at,
    required this.updated_at,
  });

  factory WithdrawalRecord.fromJson(Map<String, dynamic> json) =>
      _$WithdrawalRecordFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawalRecordToJson(this);
}

/// 账户类型
enum AccountType {
  alipay('alipay'),
  wechat('wechat'),
  bank('bank');

  final String value;
  const AccountType(this.value);

  static AccountType fromValue(String value) {
    return AccountType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AccountType.alipay,
    );
  }
}

/// 佣金状态
enum CommissionStatus {
  pending('pending'),
  settled('settled'),
  cancelled('cancelled');

  final String value;
  const CommissionStatus(this.value);

  static CommissionStatus fromValue(String value) {
    return CommissionStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => CommissionStatus.pending,
    );
  }
}

/// 提现状态
enum WithdrawalStatus {
  pending('pending'),
  processing('processing'),
  completed('completed'),
  rejected('rejected');

  final String value;
  const WithdrawalStatus(this.value);

  static WithdrawalStatus fromValue(String value) {
    return WithdrawalStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => WithdrawalStatus.pending,
    );
  }
}
