import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/models/api_response.dart';
import '../../../../core/models/auth_models.dart';
import '../../../../core/network/api_service.dart';

/// 认证远程数据源
@injectable
@Environment(di.Environment.prod)
class AuthRemoteDataSource {
  final ApiService _apiService;

  AuthRemoteDataSource(this._apiService);

  /// 发送短信验证码
  Future<int> sendSmsCode({
    required String phone,
    required String type,
  }) async {
    return await _apiService.post(
      ApiEndpoints.sendSmsCode,
      data: SendSmsCodeRequest(
        phone: phone,
        type: type,
      ).toJson(),
      parser: (data) {
        return (data['expire_in'] as num?)?.toInt() ?? 300;
      },
    );
  }

  /// 验证短信验证码
  Future<bool> verifySmsCode({
    required String phone,
    required String code,
    required String type,
  }) async {
    return await _apiService.post(
      ApiEndpoints.verifySmsCode,
      data: VerifySmsCodeRequest(
        phone: phone,
        code: code,
        type: type,
      ).toJson(),
      parser: (data) {
        return data['is_valid'] as bool? ?? false;
      },
    );
  }

  /// 用户注册
  Future<AuthResponse> register({
    required String phone,
    required String code,
    String? nickname,
    String? avatar,
  }) async {
    return await _apiService.post(
      ApiEndpoints.register,
      data: RegisterRequest(
        phone: phone,
        code: code,
        nickname: nickname,
        avatar: avatar,
      ).toJson(),
      parser: (data) {
        return AuthResponse.fromJson(data);
      },
    );
  }

  /// 用户登录
  Future<AuthResponse> login({
    required String phone,
    required String code,
  }) async {
    return await _apiService.post(
      ApiEndpoints.login,
      data: LoginRequest(
        phone: phone,
        code: code,
      ).toJson(),
      parser: (data) {
        return AuthResponse.fromJson(data);
      },
    );
  }

  /// 刷新Token
  Future<RefreshTokenResponse> refreshToken({
    required String refreshToken,
  }) async {
    return await _apiService.post(
      ApiEndpoints.refreshToken,
      data: RefreshTokenRequest(
        refresh_token: refreshToken,
      ).toJson(),
      parser: (data) {
        return RefreshTokenResponse.fromJson(data);
      },
    );
  }

  /// 退出登录
  Future<void> logout() async {
    await _apiService.post(
      ApiEndpoints.logout,
      parser: (data) => null,
    );
  }

  /// 获取当前用户信息
  Future<UserInfo> getCurrentUser(String userId) async {
    return await _apiService.get(
      ApiEndpoints.user(int.parse(userId)),
      parser: (data) {
        return UserInfo.fromJson(data);
      },
    );
  }

  /// 更新用户资料
  Future<UserInfo> updateProfile({
    required String userId,
    String? nickname,
    String? avatar,
    String? bio,
    String? email,
    String? background,
  }) async {
    return await _apiService.put(
      ApiEndpoints.user(int.parse(userId)),
      data: {
        if (nickname != null) 'nickname': nickname,
        if (avatar != null) 'avatar': avatar,
        if (bio != null) 'bio': bio,
        if (email != null) 'email': email,
        if (background != null) 'background': background,
      },
      parser: (data) {
        return UserInfo.fromJson(data);
      },
    );
  }
}
