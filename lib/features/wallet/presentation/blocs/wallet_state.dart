import 'package:equatable/equatable.dart';
import '../../domain/entities/wallet_entity.dart';

abstract class WalletState extends Equatable {
  const WalletState();

  @override
  List<Object?> get props => [];
}

class WalletInitial extends WalletState {
  const WalletInitial();
}

class WalletLoading extends WalletState {
  const WalletLoading();
}

class WalletLoaded extends WalletState {
  final WalletEntity wallet;
  final CommissionListEntity? commissions;
  final WithdrawalListEntity? withdrawals;
  final GmvTrendEntity? gmvTrend;
  final String selectedPeriod;
  final bool isLoadingCommissions;
  final bool isLoadingWithdrawals;
  final bool isLoadingGmvTrend;
  final bool isWithdrawing;

  const WalletLoaded({
    required this.wallet,
    this.commissions,
    this.withdrawals,
    this.gmvTrend,
    this.selectedPeriod = '7d',
    this.isLoadingCommissions = false,
    this.isLoadingWithdrawals = false,
    this.isLoadingGmvTrend = false,
    this.isWithdrawing = false,
  });

  WalletLoaded copyWith({
    WalletEntity? wallet,
    CommissionListEntity? commissions,
    WithdrawalListEntity? withdrawals,
    GmvTrendEntity? gmvTrend,
    String? selectedPeriod,
    bool? isLoadingCommissions,
    bool? isLoadingWithdrawals,
    bool? isLoadingGmvTrend,
    bool? isWithdrawing,
  }) {
    return WalletLoaded(
      wallet: wallet ?? this.wallet,
      commissions: commissions ?? this.commissions,
      withdrawals: withdrawals ?? this.withdrawals,
      gmvTrend: gmvTrend ?? this.gmvTrend,
      selectedPeriod: selectedPeriod ?? this.selectedPeriod,
      isLoadingCommissions: isLoadingCommissions ?? this.isLoadingCommissions,
      isLoadingWithdrawals:
          isLoadingWithdrawals ?? this.isLoadingWithdrawals,
      isLoadingGmvTrend: isLoadingGmvTrend ?? this.isLoadingGmvTrend,
      isWithdrawing: isWithdrawing ?? this.isWithdrawing,
    );
  }

  @override
  List<Object?> get props => [
        wallet,
        commissions,
        withdrawals,
        gmvTrend,
        selectedPeriod,
        isLoadingCommissions,
        isLoadingWithdrawals,
        isLoadingGmvTrend,
        isWithdrawing,
      ];
}

class WalletError extends WalletState {
  final String message;

  const WalletError({required this.message});

  @override
  List<Object?> get props => [message];
}