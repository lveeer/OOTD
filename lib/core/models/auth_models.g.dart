// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendSmsCodeRequest _$SendSmsCodeRequestFromJson(Map<String, dynamic> json) =>
    SendSmsCodeRequest(
      phone: json['phone'] as String,
      type: json['type'] as String,
    );

Map<String, dynamic> _$SendSmsCodeRequestToJson(SendSmsCodeRequest instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'type': instance.type,
    };

VerifySmsCodeRequest _$VerifySmsCodeRequestFromJson(
        Map<String, dynamic> json) =>
    VerifySmsCodeRequest(
      phone: json['phone'] as String,
      code: json['code'] as String,
      type: json['type'] as String,
    );

Map<String, dynamic> _$VerifySmsCodeRequestToJson(
        VerifySmsCodeRequest instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'code': instance.code,
      'type': instance.type,
    };

VerifySmsCodeResponse _$VerifySmsCodeResponseFromJson(
        Map<String, dynamic> json) =>
    VerifySmsCodeResponse(
      is_valid: json['is_valid'] as bool,
    );

Map<String, dynamic> _$VerifySmsCodeResponseToJson(
        VerifySmsCodeResponse instance) =>
    <String, dynamic>{
      'is_valid': instance.is_valid,
    };

RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) =>
    RegisterRequest(
      phone: json['phone'] as String,
      code: json['code'] as String,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$RegisterRequestToJson(RegisterRequest instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'code': instance.code,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
    };

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) => LoginRequest(
      phone: json['phone'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'code': instance.code,
    };

RefreshTokenRequest _$RefreshTokenRequestFromJson(Map<String, dynamic> json) =>
    RefreshTokenRequest(
      refresh_token: json['refresh_token'] as String,
    );

Map<String, dynamic> _$RefreshTokenRequestToJson(
        RefreshTokenRequest instance) =>
    <String, dynamic>{
      'refresh_token': instance.refresh_token,
    };

RefreshTokenResponse _$RefreshTokenResponseFromJson(
        Map<String, dynamic> json) =>
    RefreshTokenResponse(
      access_token: json['access_token'] as String,
      expires_in: (json['expires_in'] as num).toInt(),
    );

Map<String, dynamic> _$RefreshTokenResponseToJson(
        RefreshTokenResponse instance) =>
    <String, dynamic>{
      'access_token': instance.access_token,
      'expires_in': instance.expires_in,
    };

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) => AuthResponse(
      access_token: json['access_token'] as String,
      refresh_token: json['refresh_token'] as String,
      expires_in: (json['expires_in'] as num).toInt(),
      user: UserInfo.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthResponseToJson(AuthResponse instance) =>
    <String, dynamic>{
      'access_token': instance.access_token,
      'refresh_token': instance.refresh_token,
      'expires_in': instance.expires_in,
      'user': instance.user,
    };

UserInfo _$UserInfoFromJson(Map<String, dynamic> json) => UserInfo(
      id: (json['id'] as num).toInt(),
      phone: json['phone'] as String,
      email: json['email'] as String?,
      nickname: json['nickname'] as String?,
      avatar: json['avatar'] as String?,
      background: json['background'] as String?,
      bio: json['bio'] as String?,
      status: json['status'] as String,
      is_verified: json['is_verified'] as bool,
      taobao_pid: json['taobao_pid'] as String?,
      jd_pid: json['jd_pid'] as String?,
      followers_count: (json['followers_count'] as num).toInt(),
      following_count: (json['following_count'] as num).toInt(),
      posts_count: (json['posts_count'] as num).toInt(),
      balance: (json['balance'] as num?)?.toDouble(),
      total_commission: (json['total_commission'] as num?)?.toDouble(),
      last_login_at: json['last_login_at'] as String?,
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String,
    );

Map<String, dynamic> _$UserInfoToJson(UserInfo instance) => <String, dynamic>{
      'id': instance.id,
      'phone': instance.phone,
      'email': instance.email,
      'nickname': instance.nickname,
      'avatar': instance.avatar,
      'background': instance.background,
      'bio': instance.bio,
      'status': instance.status,
      'is_verified': instance.is_verified,
      'taobao_pid': instance.taobao_pid,
      'jd_pid': instance.jd_pid,
      'followers_count': instance.followers_count,
      'following_count': instance.following_count,
      'posts_count': instance.posts_count,
      'balance': instance.balance,
      'total_commission': instance.total_commission,
      'last_login_at': instance.last_login_at,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
    };
