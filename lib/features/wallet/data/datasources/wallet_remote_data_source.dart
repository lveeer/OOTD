import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/wallet_models.dart';
import '../../../../core/network/api_service.dart';

/// 钱包远程数据源
@injectable
class WalletRemoteDataSource {
  final ApiService _apiService;

  WalletRemoteDataSource(this._apiService);

  /// 获取钱包信息
  Future<Wallet> getWallet() async {
    return await _apiService.get(
      ApiEndpoints.wallet,
      parser: (data) {
        return Wallet.fromJson(data);
      },
    );
  }

  /// 获取佣金记录
  Future<CommissionPaginatedResponse> getCommissions({
    int page = 1,
    int size = 20,
    String? status,
  }) async {
    final queryParameters = <String, dynamic>{
      'page': page,
      'size': size,
    };
    if (status != null) {
      queryParameters['status'] = status;
    }

    return await _apiService.get(
      ApiEndpoints.commissions,
      queryParameters: queryParameters,
      parser: (data) {
        return CommissionPaginatedResponse.fromJson(
          data,
          (json) => json as Map<String, dynamic>,
        );
      },
    );
  }

  /// 申请提现
  Future<void> withdraw({
    required double amount,
    required String accountType,
    required String account,
    String? accountName,
    String? remark,
  }) async {
    await _apiService.postNoData(
      ApiEndpoints.withdraw,
      data: WithdrawRequest(
        amount: amount,
        account_type: accountType,
        account: account,
        account_name: accountName,
        remark: remark,
      ).toJson(),
    );
  }

  /// 获取提现记录
  Future<WithdrawalPaginatedResponse> getWithdrawals({
    int page = 1,
    int size = 20,
    String? status,
  }) async {
    final queryParameters = <String, dynamic>{
      'page': page,
      'size': size,
    };
    if (status != null) {
      queryParameters['status'] = status;
    }

    return await _apiService.get(
      ApiEndpoints.withdrawals,
      queryParameters: queryParameters,
      parser: (data) {
        return WithdrawalPaginatedResponse.fromJson(
          data,
          (json) => json as Map<String, dynamic>,
        );
      },
    );
  }
}