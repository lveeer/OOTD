import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/send_sms_code_usecase.dart';
import '../../domain/repositories/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final SendSmsCodeUseCase sendSmsCodeUseCase;
  final AuthRepository authRepository;

  AuthBloc({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.sendSmsCodeUseCase,
    required this.authRepository,
  }) : super(AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<SendSmsCodeRequested>(_onSendSmsCodeRequested);
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await authRepository.isLoggedIn();

    final isLoggedIn = result.getOrElse(() => false);

    if (isLoggedIn) {
      final userResult = await authRepository.getCurrentUser();
      userResult.fold(
        (failure) => emit(AuthUnauthenticated()),
        (user) => emit(user != null
            ? AuthAuthenticated(user: user)
            : AuthUnauthenticated()),
      );
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await loginUseCase(LoginParams(
      phone: event.phone,
      smsCode: event.smsCode,
    ));

    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    await authRepository.logout();
    emit(AuthUnauthenticated());
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await registerUseCase(RegisterParams(
      phone: event.phone,
      smsCode: event.smsCode,
      nickname: event.nickname,
    ));

    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  Future<void> _onSendSmsCodeRequested(
    SendSmsCodeRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(SmsCodeSending());

    final result = await sendSmsCodeUseCase(
      SendSmsCodeParams(phone: event.phone, type: event.type),
    );

    result.fold(
      (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
      (success) => emit(SmsCodeSent()),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return (failure as ServerFailure).message;
      case NetworkFailure:
        return (failure as NetworkFailure).message;
      case UnauthorizedFailure:
        return (failure as UnauthorizedFailure).message;
      case ValidationFailure:
        return (failure as ValidationFailure).message;
      case UnknownFailure:
        return (failure as UnknownFailure).message;
      case ForbiddenFailure:
        return (failure as ForbiddenFailure).message;
      case NotFoundFailure:
        return (failure as NotFoundFailure).message;
      case TooManyRequestsFailure:
        return (failure as TooManyRequestsFailure).message;
      case CacheFailure:
        return (failure as CacheFailure).message;
      case PermissionDeniedFailure:
        return (failure as PermissionDeniedFailure).message;
      default:
        return failure.message.isNotEmpty ? failure.message : '未知错误';
    }
  }
}
