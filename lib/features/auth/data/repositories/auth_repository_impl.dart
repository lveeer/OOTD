import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/storage/secure_storage_helper.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/user_model.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SecureStorageHelper secureStorage;
  final DioClient dioClient;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorage,
    required this.dioClient,
  });

  @override
  Future<Either<Failure, UserEntity>> login({
    required String phone,
    required String smsCode,
  }) async {
    try {
      final authResponse = await remoteDataSource.login(
        phone: phone,
        code: smsCode,
      );

      await secureStorage.setToken(authResponse.access_token);
      await secureStorage.setRefreshToken(authResponse.refresh_token);
      await secureStorage.setUserId(authResponse.user.id.toString());

      // 更新 DioClient 的 token
      dioClient.updateAuthToken(authResponse.access_token);

      // 将 AuthResponse 转换为 UserEntity
      return Right(UserEntity(
        id: authResponse.user.id.toString(),
        phone: authResponse.user.phone,
        nickname: authResponse.user.nickname ?? '',
        avatar: authResponse.user.avatar,
        background: authResponse.user.background,
        bio: authResponse.user.bio,
        email: authResponse.user.email,
        token: authResponse.access_token,
        refreshToken: authResponse.refresh_token,
        followersCount: authResponse.user.followers_count,
        followingCount: authResponse.user.following_count,
        postsCount: authResponse.user.posts_count,
        isVerified: authResponse.user.is_verified,
        createdAt:
            DateTime.tryParse(authResponse.user.created_at) ?? DateTime.now(),
        updatedAt: DateTime.tryParse(authResponse.user.updated_at),
      ));
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> sendSmsCode({
    required String phone,
    required String type,
  }) async {
    try {
      await remoteDataSource.sendSmsCode(
        phone: phone,
        type: type,
      );
      return const Right(true);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> verifySmsCode({
    required String phone,
    required String code,
  }) async {
    try {
      await remoteDataSource.verifySmsCode(
        phone: phone,
        code: code,
        type: 'login', // 默认为登录类型
      );
      return const Right(true);
    } on ValidationException catch (e) {
      return Left(ValidationFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> register({
    required String phone,
    required String smsCode,
    required String nickname,
  }) async {
    try {
      final authResponse = await remoteDataSource.register(
        phone: phone,
        code: smsCode,
        nickname: nickname,
      );

      await secureStorage.setToken(authResponse.access_token);
      await secureStorage.setRefreshToken(authResponse.refresh_token);
      await secureStorage.setUserId(authResponse.user.id.toString());

      // 更新 DioClient 的 token
      dioClient.updateAuthToken(authResponse.access_token);

      // 将 AuthResponse 转换为 UserEntity
      return Right(UserEntity(
        id: authResponse.user.id.toString(),
        phone: authResponse.user.phone,
        nickname: authResponse.user.nickname ?? '',
        avatar: authResponse.user.avatar,
        background: authResponse.user.background,
        bio: authResponse.user.bio,
        email: authResponse.user.email,
        token: authResponse.access_token,
        refreshToken: authResponse.refresh_token,
        followersCount: authResponse.user.followers_count,
        followingCount: authResponse.user.following_count,
        postsCount: authResponse.user.posts_count,
        isVerified: authResponse.user.is_verified,
        createdAt:
            DateTime.tryParse(authResponse.user.created_at) ?? DateTime.now(),
        updatedAt: DateTime.tryParse(authResponse.user.updated_at),
      ));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> logout() async {
    try {
      await remoteDataSource.logout();
      await secureStorage.clearAll();
      dioClient.updateAuthToken(null);
      return const Right(true);
    } catch (e) {
      await secureStorage.clearAll();
      dioClient.updateAuthToken(null);
      return const Right(true);
    }
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    try {
      final token = await secureStorage.getToken();
      if (token == null || token.isEmpty) {
        return const Right(null);
      }

      // 更新 DioClient 的 token
      dioClient.updateAuthToken(token);

      final userId = await secureStorage.getUserId();
      if (userId == null || userId.isEmpty) {
        return const Right(null);
      }

      final userInfo = await remoteDataSource.getCurrentUser(userId);

      return Right(UserEntity(
        id: userInfo.id.toString(),
        phone: userInfo.phone,
        nickname: userInfo.nickname ?? '',
        avatar: userInfo.avatar,
        background: userInfo.background,
        bio: userInfo.bio,
        email: userInfo.email,
        token: token,
        refreshToken: await secureStorage.getRefreshToken(),
        followersCount: userInfo.followers_count,
        followingCount: userInfo.following_count,
        postsCount: userInfo.posts_count,
        isVerified: userInfo.is_verified,
        createdAt: DateTime.tryParse(userInfo.created_at) ?? DateTime.now(),
        updatedAt: DateTime.tryParse(userInfo.updated_at),
      ));
    } on UnauthorizedException {
      await secureStorage.clearAll();
      return const Right(null);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final token = await secureStorage.getToken();
      return Right(token != null && token.isNotEmpty);
    } catch (e) {
      return const Right(false);
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateProfile({
    String? nickname,
    String? avatar,
    String? bio,
  }) async {
    try {
      // TODO: 实现更新用户信息的逻辑
      // 暂时抛出未实现异常，等待后端接口实现
      throw UnimplementedError('updateProfile not yet implemented');
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> refreshToken() async {
    try {
      final refreshToken = await secureStorage.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        return const Left(UnauthorizedFailure(message: '未登录'));
      }

      final refreshResponse = await remoteDataSource.refreshToken(
        refreshToken: refreshToken,
      );
      await secureStorage.setToken(refreshResponse.access_token);
      // 更新 DioClient 的 token
      dioClient.updateAuthToken(refreshResponse.access_token);
      // RefreshTokenResponse 不返回新的 refresh_token，保持原样

      return const Right(true);
    } on UnauthorizedException {
      await secureStorage.clearAll();
      return const Left(UnauthorizedFailure(message: '登录已过期'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
