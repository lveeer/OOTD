import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../datasources/discover_remote_data_source.dart';
import '../../domain/entities/topic_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/discover_repository.dart';

/// 发现页仓库实现
@Injectable(as: DiscoverRepository)
class DiscoverRepositoryImpl implements DiscoverRepository {
  final DiscoverRemoteDataSource remoteDataSource;

  DiscoverRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<TopicEntity>>> getHotTopics({
    int limit = 10,
  }) async {
    try {
      final data = await remoteDataSource.getHotTopics(limit: limit);
      if (data is Map<String, dynamic> && data.containsKey('data')) {
        final topics = data['data'] as List;
        return Right(topics.map((t) => _toTopicEntity(t)).toList());
      }
      return const Right([]);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      // 如果是 Mock 模式下返回的异常，尝试返回空列表
      if (e is Exception && e.toString().contains('暂未实现')) {
        return const Right([]);
      }
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<UserEntity>>> getRecommendedUsers({
    int page = 1,
    int size = 20,
  }) async {
    try {
      final data = await remoteDataSource.getRecommendedUsers(
        page: page,
        size: size,
      );
      if (data is Map<String, dynamic> && data.containsKey('data')) {
        final users = data['data'] as List;
        return Right(users.map((u) => _toUserEntity(u)).toList());
      }
      return const Right([]);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      // 如果是 Mock 模式下返回的异常，尝试返回空列表
      if (e is Exception && e.toString().contains('暂未实现')) {
        return const Right([]);
      }
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PostEntity>>> getTrendingPosts({
    int page = 1,
    int size = 20,
  }) async {
    try {
      final data = await remoteDataSource.getTrendingPosts(
        page: page,
        size: size,
      );
      if (data is Map<String, dynamic> && data.containsKey('data')) {
        // 推荐流返回的数据格式可能是 {data: {list: [...], ...}}
        final innerData = data['data'];
        if (innerData is Map<String, dynamic> && innerData.containsKey('list')) {
          return Right((innerData['list'] as List).map((p) => _toPostEntity(p)).toList());
        }
        return Right((innerData as List).map((p) => _toPostEntity(p)).toList());
      }
      return const Right([]);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> followUser(String userId) async {
    try {
      await remoteDataSource.followUser(userId);
      return const Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> unfollowUser(String userId) async {
    try {
      await remoteDataSource.unfollowUser(userId);
      return const Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  TopicEntity _toTopicEntity(dynamic data) {
    final json = data as Map<String, dynamic>;
    return TopicEntity(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      postCount: json['post_count'] as int? ?? 0,
      isHot: json['is_hot'] as bool? ?? false,
      coverImage: json['cover_image']?.toString(),
    );
  }

  UserEntity _toUserEntity(dynamic data) {
    final json = data as Map<String, dynamic>;
    return UserEntity(
      id: json['id']?.toString() ?? '',
      nickname: json['nickname']?.toString() ?? '',
      avatar: json['avatar']?.toString() ?? '',
      bio: json['bio']?.toString() ?? '',
      followersCount: json['followers_count'] as int? ?? 0,
      followingCount: json['following_count'] as int? ?? 0,
      postsCount: json['posts_count'] as int? ?? 0,
      isVerified: json['is_verified'] as bool? ?? false,
    );
  }

  PostEntity _toPostEntity(dynamic data) {
    final json = data as Map<String, dynamic>;
    return PostEntity(
      id: json['id']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
      author: _toUserEntity(json['author']),
      images: (json['images'] as List?)?.map((e) => e.toString()).toList() ?? [],
      likesCount: json['like_count'] as int? ?? 0,
      commentsCount: json['comment_count'] as int? ?? 0,
      sharesCount: json['share_count'] as int? ?? 0,
      isLiked: json['is_liked'] as bool? ?? false,
      topics: (json['topics'] as List?)?.map((e) => e.toString()).toList() ?? [],
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ?? DateTime.now(),
    );
  }
}