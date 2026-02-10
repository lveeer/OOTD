import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/wallet_entity.dart';
import '../repositories/wallet_repository.dart';

@injectable
class GetWalletUseCase implements UseCase<WalletEntity, NoParams> {
  final WalletRepository repository;

  GetWalletUseCase(this.repository);

  @override
  Future<Either<Failure, WalletEntity>> call(NoParams params) {
    return repository.getWallet();
  }
}

@injectable
class GetCommissionsUseCase
    implements UseCase<CommissionListEntity, GetCommissionsParams> {
  final WalletRepository repository;

  GetCommissionsUseCase(this.repository);

  @override
  Future<Either<Failure, CommissionListEntity>> call(
      GetCommissionsParams params) {
    return repository.getCommissions(
      page: params.page,
      size: params.size,
      status: params.status,
    );
  }
}

class GetCommissionsParams {
  final int page;
  final int size;
  final String? status;

  const GetCommissionsParams({
    this.page = 1,
    this.size = 20,
    this.status,
  });
}

@injectable
class GetWithdrawalsUseCase
    implements UseCase<WithdrawalListEntity, GetWithdrawalsParams> {
  final WalletRepository repository;

  GetWithdrawalsUseCase(this.repository);

  @override
  Future<Either<Failure, WithdrawalListEntity>> call(
      GetWithdrawalsParams params) {
    return repository.getWithdrawals(
      page: params.page,
      size: params.size,
      status: params.status,
    );
  }
}

class GetWithdrawalsParams {
  final int page;
  final int size;
  final String? status;

  const GetWithdrawalsParams({
    this.page = 1,
    this.size = 20,
    this.status,
  });
}

@injectable
class WithdrawUseCase
    implements UseCase<bool, WithdrawParams> {
  final WalletRepository repository;

  WithdrawUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(WithdrawParams params) {
    return repository.withdraw(
      amount: params.amount,
      accountType: params.accountType,
      account: params.account,
      accountName: params.accountName,
      remark: params.remark,
    );
  }
}

class WithdrawParams {
  final double amount;
  final String accountType;
  final String account;
  final String? accountName;
  final String? remark;

  const WithdrawParams({
    required this.amount,
    required this.accountType,
    required this.account,
    this.accountName,
    this.remark,
  });
}

@injectable
class GetGmvTrendUseCase
    implements UseCase<GmvTrendEntity, GetGmvTrendParams> {
  final WalletRepository repository;

  GetGmvTrendUseCase(this.repository);

  @override
  Future<Either<Failure, GmvTrendEntity>> call(GetGmvTrendParams params) {
    return repository.getGmvTrend(period: params.period);
  }
}

class GetGmvTrendParams {
  final String period;

  const GetGmvTrendParams({this.period = '7d'});
}