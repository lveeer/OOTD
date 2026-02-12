import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/post_models.dart';
import '../../../../core/models/user_models.dart';
import '../entities/user_entity.dart';

/// 用户仓储接口
abstract class UserRepository {
  /// 获取当前用户
  Future<Either<Failure, UserEntity>> getCurrentUser();

  /// 获取用户资料
  Future<Either<Failure, UserEntity>> getUserProfile(String userId);

  /// 更新用户资料
  Future<Either<Failure, UserEntity>> updateProfile({
    required String userId,
    String? nickname,
    String? avatar,
    String? background,
    String? bio,
  });

  /// 上传头像
  Future<Either<Failure, String>> uploadAvatar(String filePath);

  /// 上传背景图
  Future<Either<Failure, String>> uploadBackground(String filePath);

  /// 获取粉丝列表
  Future<Either<Failure, PaginatedData<FollowerUser>>> getFollowers({
    required String userId,
    int page,
    int size,
  });

  /// 获取关注列表
  Future<Either<Failure, PaginatedData<FollowerUser>>> getFollowing({
    required String userId,
    int page,
    int size,
  });

  /// 获取用户帖子列表
  Future<Either<Failure, List<Post>>> getUserPosts({
    required String userId,
    int page,
    int size,
  });

  /// 获取用户喜欢的帖子列表
  Future<Either<Failure, List<Post>>> getUserLikes({
    required String userId,
    int page,
    int size,
  });

  /// 获取用户收藏的帖子列表
  Future<Either<Failure, List<Post>>> getUserCollections({
    required String userId,
    int page,
    int size,
  });
}
