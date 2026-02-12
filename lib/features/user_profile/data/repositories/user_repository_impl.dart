import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/post_models.dart';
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
      isFollowing: model.is_followed,
      createdAt: DateTime.tryParse(model.created_at) ?? DateTime.now(),
      updatedAt: DateTime.tryParse(model.updated_at),
    );
  }

  @override
  Future<Either<Failure, PaginatedData<FollowerUser>>> getFollowers({
    required String userId,
    int page = 1,
    int size = 20,
  }) async {
    try {
      final followers = await remoteDataSource.getFollowers(
        userId: int.parse(userId),
        page: page,
        size: size,
      );
      return Right(followers);
    } catch (e) {
      return Left(ServerFailure(message: '获取粉丝列表失败'));
    }
  }

  @override
  Future<Either<Failure, PaginatedData<FollowerUser>>> getFollowing({
    required String userId,
    int page = 1,
    int size = 20,
  }) async {
    try {
      final following = await remoteDataSource.getFollowing(
        userId: int.parse(userId),
        page: page,
        size: size,
      );
      return Right(following);
    } catch (e) {
      return Left(ServerFailure(message: '获取关注列表失败'));
    }
  }

  @override
  Future<Either<Failure, List<Post>>> getUserPosts({
    required String userId,
    int page = 1,
    int size = 20,
  }) async {
    try {
      final response = await remoteDataSource.getUserPosts(
        userId: int.parse(userId),
        page: page,
        size: size,
      );
      final posts = response.posts
          .map((json) => Post.fromJson(json as Map<String, dynamic>))
          .toList();
      return Right(posts);
    } catch (e) {
      return Left(ServerFailure(message: '获取用户帖子失败'));
    }
  }

  @override
  Future<Either<Failure, List<Post>>> getUserLikes({
    required String userId,
    int page = 1,
    int size = 20,
  }) async {
    try {
      final response = await remoteDataSource.getUserLikes(
        userId: int.parse(userId),
        page: page,
        size: size,
      );
      final posts = response.posts
          .map((json) => Post.fromJson(json as Map<String, dynamic>))
          .toList();
      return Right(posts);
    } catch (e) {
      return Left(ServerFailure(message: '获取用户喜欢的帖子失败'));
    }
  }

  @override
  Future<Either<Failure, List<Post>>> getUserCollections({
    required String userId,
    int page = 1,
    int size = 20,
  }) async {
    try {
      final response = await remoteDataSource.getUserCollections(
        userId: int.parse(userId),
        page: page,
        size: size,
      );
      final posts = response.posts
          .map((json) => Post.fromJson(json as Map<String, dynamic>))
          .toList();
      return Right(posts);
    } catch (e) {
      return Left(ServerFailure(message: '获取用户收藏的帖子失败'));
    }
  }
}
