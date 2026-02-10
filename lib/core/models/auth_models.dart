import 'package:json_annotation/json_annotation.dart';

part 'auth_models.g.dart';

/// 发送验证码请求
@JsonSerializable()
class SendSmsCodeRequest {
  final String phone;
  final String type;

  SendSmsCodeRequest({
    required this.phone,
    required this.type,
  });

  factory SendSmsCodeRequest.fromJson(Map<String, dynamic> json) =>
      _$SendSmsCodeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SendSmsCodeRequestToJson(this);
}

/// 验证验证码请求
@JsonSerializable()
class VerifySmsCodeRequest {
  final String phone;
  final String code;
  final String type;

  VerifySmsCodeRequest({
    required this.phone,
    required this.code,
    required this.type,
  });

  factory VerifySmsCodeRequest.fromJson(Map<String, dynamic> json) =>
      _$VerifySmsCodeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VerifySmsCodeRequestToJson(this);
}

/// 验证码验证响应
@JsonSerializable()
class VerifySmsCodeResponse {
  final bool is_valid;

  VerifySmsCodeResponse({required this.is_valid});

  factory VerifySmsCodeResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifySmsCodeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VerifySmsCodeResponseToJson(this);
}

/// 注册请求
@JsonSerializable()
class RegisterRequest {
  final String phone;
  final String code;
  final String? nickname;
  final String? avatar;

  RegisterRequest({
    required this.phone,
    required this.code,
    this.nickname,
    this.avatar,
  });

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}

/// 登录请求
@JsonSerializable()
class LoginRequest {
  final String phone;
  final String code;

  LoginRequest({
    required this.phone,
    required this.code,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

/// 刷新Token请求
@JsonSerializable()
class RefreshTokenRequest {
  final String refresh_token;

  RefreshTokenRequest({required this.refresh_token});

  factory RefreshTokenRequest.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RefreshTokenRequestToJson(this);
}

/// 刷新Token响应
@JsonSerializable()
class RefreshTokenResponse {
  final String access_token;
  final int expires_in;

  RefreshTokenResponse({
    required this.access_token,
    required this.expires_in,
  });

  factory RefreshTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RefreshTokenResponseToJson(this);
}

/// 认证响应（登录/注册）
@JsonSerializable()
class AuthResponse {
  final String access_token;
  final String refresh_token;
  final int expires_in;
  final UserInfo user;

  AuthResponse({
    required this.access_token,
    required this.refresh_token,
    required this.expires_in,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);
}

/// 用户信息（简化版，用于登录返回）
@JsonSerializable()
class UserInfo {
  final int id;
  final String phone;
  final String? email;
  final String? nickname;
  final String? avatar;
  final String? background;
  final String? bio;
  final String status;
  final bool is_verified;
  final String? taobao_pid;
  final String? jd_pid;
  final int followers_count;
  final int following_count;
  final int posts_count;
  final double? balance;
  final double? total_commission;
  final String? last_login_at;
  final String created_at;
  final String updated_at;

  UserInfo({
    required this.id,
    required this.phone,
    this.email,
    this.nickname,
    this.avatar,
    this.background,
    this.bio,
    required this.status,
    required this.is_verified,
    this.taobao_pid,
    this.jd_pid,
    required this.followers_count,
    required this.following_count,
    required this.posts_count,
    this.balance,
    this.total_commission,
    this.last_login_at,
    required this.created_at,
    required this.updated_at,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) =>
      _$UserInfoFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoToJson(this);
}

/// 验证码类型
enum SmsCodeType {
  register('register'),
  login('login'),
  bind_phone('bind_phone'),
  withdraw('withdraw');

  final String value;
  const SmsCodeType(this.value);

  static SmsCodeType fromValue(String value) {
    return SmsCodeType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => SmsCodeType.login,
    );
  }
}
