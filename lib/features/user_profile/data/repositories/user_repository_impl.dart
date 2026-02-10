import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/user_models.dart';
import '../../../../core/network/api_service.dart';
import '../../../../shared/services/upload_service.dart';
import '../datasources/user_remote_data_source.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';

/// 用户仓储实现
@Injectable(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  final ApiService apiService;
  final UploadService uploadService;

  UserRepositoryImpl({
    required this.remoteDataSource,
    required this.apiService,
    required this.uploadService,
  });

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
    try {
      // 从 Mock 数据或远程获取
      final user = await remoteDataSource.getUserProfile(1);
      return Right(_mapToEntity(user));
    } catch (e) {
      return Left(ServerFailure(message: '获取用户信息失败'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getUserProfile(String userId) async {
    try {
      final user = await remoteDataSource.getUserProfile(int.parse(userId));
      return Right(_mapToEntity(user));
    } catch (e) {
      return Left(ServerFailure(message: '获取用户资料失败'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateProfile({
    required String userId,
    String? nickname,
    String? avatar,
    String? background,
    String? bio,
  }) async {
    try {
      await remoteDataSource.updateUserProfile(
        userId: int.parse(userId),
        nickname: nickname,
        avatar: avatar,
        background: background,
        bio: bio,
      );

      // 获取更新后的用户信息
      final user = await remoteDataSource.getUserProfile(int.parse(userId));
      return Right(_mapToEntity(user));
    } catch (e) {
      return Left(ServerFailure(message: '更新用户资料失败'));
    }
  }

  @override
  Future<Either<Failure, String>> uploadAvatar(String filePath) async {
    try {
      final file = File(filePath);
      final response = await uploadService.uploadImage(
        imageFile: file,
        category: 'avatar',
      );
      return Right(response.url);
    } catch (e) {
      return Left(ServerFailure(message: '上传头像失败: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, String>> uploadBackground(String filePath) async {
    try {
      final file = File(filePath);
      final response = await uploadService.uploadImage(
        imageFile: file,
        category: 'background',
      );
      return Right(response.url);
    } catch (e) {
      return Left(ServerFailure(message: '上传背景图失败: ${e.toString()}'));
    }
  }

  UserEntity _mapToEntity(User model) {
    return UserEntity(
      id: model.id.toString(),
      nickname: model.nickname ?? '',
      avatar: model.avatar,
      background: model.background,
      bio: model.bio,
      phone: model.phone,
      email: model.email,
      followersCount: model.followers_count,
      followingCount: model.following_count,
      postsCount: model.posts_count,
      isVerified: model.is_verified,
      createdAt: DateTime.tryParse(model.created_at) ?? DateTime.now(),
      updatedAt: DateTime.tryParse(model.updated_at),
    );
  }
}
