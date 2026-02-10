import 'package:equatable/equatable.dart';

abstract class WalletEvent extends Equatable {
  const WalletEvent();

  @override
  List<Object?> get props => [];
}

/// 加载钱包信息
class LoadWallet extends WalletEvent {
  const LoadWallet();
}

/// 加载佣金记录
class LoadCommissions extends WalletEvent {
  final int page;
  final int size;
  final String? status;

  const LoadCommissions({
    this.page = 1,
    this.size = 20,
    this.status,
  });

  @override
  List<Object?> get props => [page, size, status];
}

/// 加载提现记录
class LoadWithdrawals extends WalletEvent {
  final int page;
  final int size;
  final String? status;

  const LoadWithdrawals({
    this.page = 1,
    this.size = 20,
    this.status,
  });

  @override
  List<Object?> get props => [page, size, status];
}

/// 请求提现
class RequestWithdraw extends WalletEvent {
  final double amount;
  final String accountType;
  final String account;
  final String? accountName;
  final String? remark;

  const RequestWithdraw({
    required this.amount,
    required this.accountType,
    required this.account,
    this.accountName,
    this.remark,
  });

  @override
  List<Object?> get props => [amount, accountType, account, accountName, remark];
}

/// 加载GMV趋势
class LoadGmvTrend extends WalletEvent {
  final String period;

  const LoadGmvTrend({this.period = '7d'});

  @override
  List<Object?> get props => [period];
}