part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthCheckRequested extends AuthEvent {}

class LoginRequested extends AuthEvent {
  final String phone;
  final String smsCode;

  const LoginRequested({
    required this.phone,
    required this.smsCode,
  });

  @override
  List<Object?> get props => [phone, smsCode];
}

class LogoutRequested extends AuthEvent {}

class SendSmsCodeRequested extends AuthEvent {
  final String phone;
  final String type;

  const SendSmsCodeRequested({
    required this.phone,
    required this.type,
  });

  @override
  List<Object?> get props => [phone, type];
}

class RegisterRequested extends AuthEvent {
  final String phone;
  final String smsCode;
  final String nickname;

  const RegisterRequested({
    required this.phone,
    required this.smsCode,
    required this.nickname,
  });

  @override
  List<Object?> get props => [phone, smsCode, nickname];
}
