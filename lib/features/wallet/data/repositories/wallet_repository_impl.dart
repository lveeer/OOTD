import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/wallet_models.dart';
import '../../../../core/models/analytics_models.dart';
import '../../domain/entities/wallet_entity.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../datasources/wallet_remote_data_source.dart';
import '../datasources/analytics_remote_data_source.dart';

@Injectable(as: WalletRepository)
class WalletRepositoryImpl implements WalletRepository {
  final WalletRemoteDataSource walletRemoteDataSource;
  final AnalyticsRemoteDataSource analyticsRemoteDataSource;

  WalletRepositoryImpl({
    required this.walletRemoteDataSource,
    required this.analyticsRemoteDataSource,
  });

  @override
  Future<Either<Failure, WalletEntity>> getWallet() async {
    try {
      final wallet = await walletRemoteDataSource.getWallet();
      return Right(_mapWalletToEntity(wallet));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, CommissionListEntity>> getCommissions({
    int page = 1,
    int size = 20,
    String? status,
  }) async {
    try {
      final response = await walletRemoteDataSource.getCommissions(
        page: page,
        size: size,
        status: status,
      );
      return Right(_mapCommissionListToEntity(response));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, WithdrawalListEntity>> getWithdrawals({
    int page = 1,
    int size = 20,
    String? status,
  }) async {
    try {
      final response = await walletRemoteDataSource.getWithdrawals(
        page: page,
        size: size,
        status: status,
      );
      return Right(_mapWithdrawalListToEntity(response));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> withdraw({
    required double amount,
    required String accountType,
    required String account,
    String? accountName,
    String? remark,
  }) async {
    try {
      await walletRemoteDataSource.withdraw(
        amount: amount,
        accountType: accountType,
        account: account,
        accountName: accountName,
        remark: remark,
      );
      return const Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, GmvTrendEntity>> getGmvTrend({
    String period = '7d',
  }) async {
    try {
      final response = await analyticsRemoteDataSource.getGmvTrend(
        period: period,
      );
      return Right(_mapGmvTrendToEntity(response));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  WalletEntity _mapWalletToEntity(Wallet wallet) {
    return WalletEntity(
      id: wallet.id,
      userId: wallet.user_id,
      balance: wallet.balance,
      totalCommission: wallet.total_commission,
      withdrawnAmount: wallet.withdrawn_amount,
      frozenAmount: wallet.frozen_amount,
      availableBalance: wallet.available_balance,
      createdAt: DateTime.parse(wallet.created_at),
      updatedAt: DateTime.parse(wallet.updated_at),
    );
  }

  CommissionListEntity _mapCommissionListToEntity(
      dynamic response) {
    if (response is CommissionPaginatedResponse<CommissionRecord>) {
      return CommissionListEntity(
        records: response.records
            .map((r) => CommissionRecordEntity(
                  id: r.id,
                  userId: r.user_id,
                  orderId: r.order_id,
                  productId: r.product_id,
                  amount: r.amount,
                  rate: r.rate,
                  status: r.status,
                  settledAt:
                      r.settled_at != null ? DateTime.parse(r.settled_at!) : null,
                  createdAt: DateTime.parse(r.created_at),
                ))
            .toList(),
        total: response.total,
        page: response.page,
        pageSize: response.page_size,
        totalPages: response.total_pages,
        hasMore: response.has_more,
      );
    }
    // 处理dynamic类型
    final json = response as Map<String, dynamic>;
    return CommissionListEntity(
      records: (json['records'] as List)
          .map((r) => CommissionRecordEntity(
                id: r['id'] as String,
                userId: r['user_id'] as String,
                orderId: r['order_id'] as String,
                productId: r['product_id'] as String,
                amount: (r['amount'] as num).toDouble(),
                rate: (r['rate'] as num).toDouble(),
                status: r['status'] as String,
                settledAt: r['settled_at'] != null
                    ? DateTime.parse(r['settled_at'] as String)
                    : null,
                createdAt: DateTime.parse(r['created_at'] as String),
              ))
          .toList(),
      total: json['total'] as int,
      page: json['page'] as int,
      pageSize: json['page_size'] as int,
      totalPages: json['total_pages'] as int,
      hasMore: json['has_more'] as bool,
    );
  }

  WithdrawalListEntity _mapWithdrawalListToEntity(
      dynamic response) {
    if (response is WithdrawalPaginatedResponse<WithdrawalRecord>) {
      return WithdrawalListEntity(
        withdrawals: response.withdrawals
            .map((w) => WithdrawalRecordEntity(
                  id: w.id,
                  userId: w.user_id,
                  amount: w.amount,
                  accountType: w.account_type,
                  account: w.account,
                  accountName: w.account_name,
                  status: w.status,
                  remark: w.remark,
                  processedAt:
                      w.processed_at != null ? DateTime.parse(w.processed_at!) : null,
                  createdAt: DateTime.parse(w.created_at),
                  updatedAt: DateTime.parse(w.updated_at),
                ))
            .toList(),
        total: response.total,
        page: response.page,
        pageSize: response.page_size,
        totalPages: response.total_pages,
        hasMore: response.has_more,
      );
    }
    // 处理dynamic类型
    final json = response as Map<String, dynamic>;
    return WithdrawalListEntity(
      withdrawals: (json['withdrawals'] as List)
          .map((w) => WithdrawalRecordEntity(
                id: w['id'] as String,
                userId: w['user_id'] as String,
                amount: (w['amount'] as num).toDouble(),
                accountType: w['account_type'] as String,
                account: w['account'] as String,
                accountName: w['account_name'] as String?,
                status: w['status'] as String,
                remark: w['remark'] as String?,
                processedAt: w['processed_at'] != null
                    ? DateTime.parse(w['processed_at'] as String)
                    : null,
                createdAt: DateTime.parse(w['created_at'] as String),
                updatedAt: DateTime.parse(w['updated_at'] as String),
              ))
          .toList(),
      total: json['total'] as int,
      page: json['page'] as int,
      pageSize: json['page_size'] as int,
      totalPages: json['total_pages'] as int,
      hasMore: json['has_more'] as bool,
    );
  }

  GmvTrendEntity _mapGmvTrendToEntity(GmvTrendResponse response) {
    return GmvTrendEntity(
      period: response.period,
      totalGmv: response.total_gmv,
      trend: response.trend
          .map((p) => GmvTrendPointEntity(
                date: p.date,
                gmv: p.gmv,
                orders: p.orders,
              ))
          .toList(),
    );
  }
}