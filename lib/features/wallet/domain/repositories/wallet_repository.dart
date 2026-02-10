import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/wallet_entity.dart';

abstract class WalletRepository {
  Future<Either<Failure, WalletEntity>> getWallet();
  Future<Either<Failure, CommissionListEntity>> getCommissions({
    int page,
    int size,
    String? status,
  });
  Future<Either<Failure, WithdrawalListEntity>> getWithdrawals({
    int page,
    int size,
    String? status,
  });
  Future<Either<Failure, bool>> withdraw({
    required double amount,
    required String accountType,
    required String account,
    String? accountName,
    String? remark,
  });
  Future<Either<Failure, GmvTrendEntity>> getGmvTrend({
    String period,
  });
}