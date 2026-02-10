import 'package:injectable/injectable.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/mock/mock_config.dart';
import '../../../../core/mock/mock_user_data.dart' as mock_data;
import '../../../../core/models/auth_models.dart';
import 'auth_remote_data_source.dart';

/// Mock 认证数据源
@Injectable(as: AuthRemoteDataSource, env: [di.Environment.mock])
class AuthRemoteDataSourceMock implements AuthRemoteDataSource {
  @override
  Future<AuthResponse> login({
    required String phone,
    required String code,
  }) async {
    // 模拟网络延迟
    await Future.delayed(const Duration(milliseconds: 500));

    // 验证测试账号
    if (phone == MockConfig.testPhone && code == MockConfig.testSmsCode) {
      return AuthResponse(
        access_token: mock_data.MockUserData.token,
        refresh_token: mock_data.MockUserData.refreshToken,
        expires_in: 7200,
        user: UserInfo(
          id: int.parse(mock_data.MockUserData.userId),
          phone: mock_data.MockUserData.phone,
          email: '',
          nickname: mock_data.MockUserData.nickname,
          avatar: mock_data.MockUserData.avatar,
          background: '',
          bio: '',
          status: 'active',
          is_verified: false,
          taobao_pid: '',
          jd_pid: '',
          followers_count: 128,
          following_count: 56,
          posts_count: 42,
          balance: 1000,
          total_commission: 500,
          last_login_at: DateTime.now().toIso8601String(),
          created_at: DateTime.now()
              .subtract(const Duration(days: 30))
              .toIso8601String(),
          updated_at: DateTime.now().toIso8601String(),
        ),
      );
    }

    throw Exception('手机号或验证码错误');
  }

  @override
  Future<int> sendSmsCode({
    required String phone,
    required String type,
  }) async {
    // 模拟网络延迟
    await Future.delayed(const Duration(milliseconds: 300));

    if (phone != MockConfig.testPhone) {
      throw Exception('手机号不存在');
    }
    return 300; // 返回过期时间（秒）
  }

  @override
  Future<bool> verifySmsCode({
    required String phone,
    required String code,
    required String type,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    if (phone != MockConfig.testPhone || code != MockConfig.testSmsCode) {
      throw Exception('验证码错误');
    }
    return true;
  }

  @override
  Future<AuthResponse> register({
    required String phone,
    required String code,
    String? nickname,
    String? avatar,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (phone == MockConfig.testPhone && code == MockConfig.testSmsCode) {
      return AuthResponse(
        access_token: mock_data.MockUserData.token,
        refresh_token: mock_data.MockUserData.refreshToken,
        expires_in: 7200,
        user: UserInfo(
          id: int.parse(mock_data.MockUserData.userId),
          phone: mock_data.MockUserData.phone,
          email: '',
          nickname: nickname ?? mock_data.MockUserData.nickname,
          avatar: avatar ?? mock_data.MockUserData.avatar,
          background: '',
          bio: '',
          status: 'active',
          is_verified: false,
          taobao_pid: '',
          jd_pid: '',
          followers_count: 0,
          following_count: 0,
          posts_count: 0,
          balance: 0,
          total_commission: 0,
          last_login_at: '0001-01-01T00:00:00Z',
          created_at: DateTime.now().toIso8601String(),
          updated_at: DateTime.now().toIso8601String(),
        ),
      );
    }

    throw Exception('注册失败');
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<RefreshTokenResponse> refreshToken({
    required String refreshToken,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    if (refreshToken != mock_data.MockUserData.refreshToken) {
      throw Exception('Refresh Token 无效');
    }

    return RefreshTokenResponse(
      access_token: mock_data.MockUserData.token,
      expires_in: 7200,
    );
  }

  @override
  Future<UserInfo> getCurrentUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    if (userId != mock_data.MockUserData.userId) {
      throw Exception('用户不存在');
    }

    return UserInfo(
      id: int.parse(mock_data.MockUserData.userId),
      phone: mock_data.MockUserData.phone,
      email: '',
      nickname: mock_data.MockUserData.nickname,
      avatar: mock_data.MockUserData.avatar,
      background: '',
      bio: mock_data.MockUserData.bio,
      status: 'active',
      is_verified: mock_data.MockUserData.isVerified,
      taobao_pid: '',
      jd_pid: '',
      followers_count: mock_data.MockUserData.followersCount,
      following_count: mock_data.MockUserData.followingCount,
      posts_count: mock_data.MockUserData.postsCount,
      balance: 1000,
      total_commission: 500,
      last_login_at: DateTime.now().toIso8601String(),
      created_at:
          DateTime.now().subtract(const Duration(days: 30)).toIso8601String(),
      updated_at: DateTime.now().toIso8601String(),
    );
  }
}
