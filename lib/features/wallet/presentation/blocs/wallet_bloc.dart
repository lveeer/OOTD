import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/wallet_entity.dart';
import '../../domain/usecases/get_wallet_usecase.dart';
import 'wallet_event.dart';
import 'wallet_state.dart';

@injectable
class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final GetWalletUseCase getWalletUseCase;
  final GetCommissionsUseCase getCommissionsUseCase;
  final GetWithdrawalsUseCase getWithdrawalsUseCase;
  final WithdrawUseCase withdrawUseCase;
  final GetGmvTrendUseCase getGmvTrendUseCase;

  WalletBloc({
    required this.getWalletUseCase,
    required this.getCommissionsUseCase,
    required this.getWithdrawalsUseCase,
    required this.withdrawUseCase,
    required this.getGmvTrendUseCase,
  }) : super(WalletInitial()) {
    on<LoadWallet>(_onLoadWallet);
    on<LoadCommissions>(_onLoadCommissions);
    on<LoadWithdrawals>(_onLoadWithdrawals);
    on<RequestWithdraw>(_onRequestWithdraw);
    on<LoadGmvTrend>(_onLoadGmvTrend);
  }

  Future<void> _onLoadWallet(
    LoadWallet event,
    Emitter<WalletState> emit,
  ) async {
    emit(WalletLoading());
    final result = await getWalletUseCase.call(NoParams());
    result.fold(
      (failure) => emit(WalletError(message: _mapFailureToMessage(failure))),
      (wallet) => emit(WalletLoaded(wallet: wallet)),
    );
  }

  Future<void> _onLoadCommissions(
    LoadCommissions event,
    Emitter<WalletState> emit,
  ) async {
    final currentState = state;
    if (currentState is WalletLoaded) {
      emit(currentState.copyWith(isLoadingCommissions: true));
    }

    final result = await getCommissionsUseCase(
      GetCommissionsParams(
        page: event.page,
        size: event.size,
        status: event.status,
      ),
    );
    result.fold(
      (failure) {
        if (currentState is WalletLoaded) {
          emit(currentState.copyWith(isLoadingCommissions: false));
        }
        emit(WalletError(message: _mapFailureToMessage(failure)));
      },
      (commissions) {
        if (currentState is WalletLoaded) {
          emit(currentState.copyWith(
            commissions: commissions,
            isLoadingCommissions: false,
          ));
        }
      },
    );
  }

  Future<void> _onLoadWithdrawals(
    LoadWithdrawals event,
    Emitter<WalletState> emit,
  ) async {
    final currentState = state;
    if (currentState is WalletLoaded) {
      emit(currentState.copyWith(isLoadingWithdrawals: true));
    }

    final result = await getWithdrawalsUseCase(
      GetWithdrawalsParams(
        page: event.page,
        size: event.size,
        status: event.status,
      ),
    );
    result.fold(
      (failure) {
        if (currentState is WalletLoaded) {
          emit(currentState.copyWith(isLoadingWithdrawals: false));
        }
        emit(WalletError(message: _mapFailureToMessage(failure)));
      },
      (withdrawals) {
        if (currentState is WalletLoaded) {
          emit(currentState.copyWith(
            withdrawals: withdrawals,
            isLoadingWithdrawals: false,
          ));
        }
      },
    );
  }

  Future<void> _onRequestWithdraw(
    RequestWithdraw event,
    Emitter<WalletState> emit,
  ) async {
    final currentState = state;
    if (currentState is WalletLoaded) {
      emit(currentState.copyWith(isWithdrawing: true));
    }

    final result = await withdrawUseCase(
      WithdrawParams(
        amount: event.amount,
        accountType: event.accountType,
        account: event.account,
        accountName: event.accountName,
        remark: event.remark,
      ),
    );
    result.fold(
      (failure) {
        if (currentState is WalletLoaded) {
          emit(currentState.copyWith(isWithdrawing: false));
        }
        emit(WalletError(message: _mapFailureToMessage(failure)));
      },
      (success) {
        if (currentState is WalletLoaded) {
          emit(currentState.copyWith(isWithdrawing: false));
          // 重新加载钱包信息
          add(LoadWallet());
        }
      },
    );
  }

  Future<void> _onLoadGmvTrend(
    LoadGmvTrend event,
    Emitter<WalletState> emit,
  ) async {
    final currentState = state;
    if (currentState is WalletLoaded) {
      emit(currentState.copyWith(isLoadingGmvTrend: true));
    }

    final result = await getGmvTrendUseCase(
      GetGmvTrendParams(period: event.period),
    );
    result.fold(
      (failure) {
        if (currentState is WalletLoaded) {
          emit(currentState.copyWith(isLoadingGmvTrend: false));
        }
        emit(WalletError(message: _mapFailureToMessage(failure)));
      },
      (gmvTrend) {
        if (currentState is WalletLoaded) {
          emit(currentState.copyWith(
            gmvTrend: gmvTrend,
            isLoadingGmvTrend: false,
            selectedPeriod: event.period,
          ));
        }
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return (failure as ServerFailure).message;
      case NetworkFailure:
        return (failure as NetworkFailure).message;
      case UnauthorizedFailure:
        return '未登录或登录已过期';
      default:
        return '发生未知错误，请稍后重试';
    }
  }
}