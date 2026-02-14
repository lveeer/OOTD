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
      // ApiService 已经返回了 apiResponse.data，所以直接检查数据类型
      if (data is List) {
        return Right(data.map((t) => _toTopicEntity(t)).toList());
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
      // ApiService 已经返回了 apiResponse.data，直接检查数据类型
      // API 返回格式: {items: [...], total: ..., ...}
      if (data is Map<String, dynamic> && data.containsKey('items')) {
        return Right((data['items'] as List).map((u) => _toUserEntity(u)).toList());
      }
      // 兼容直接返回列表的格式
      if (data is List) {
        return Right(data.map((u) => _toUserEntity(u)).toList());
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
        period: '24h',
      );
      // ApiService 已经返回了 apiResponse.data，直接检查数据类型
      // API 返回格式: {posts: [...], total: ..., ...}
      List<PostEntity> posts = [];
      if (data is Map<String, dynamic> && data.containsKey('posts')) {
        posts = (data['posts'] as List)
            .map((p) => _toPostEntity(p))
            .where((p) => p.id != '0' && p.id.isNotEmpty)
            .toList();
      } else if (data is Map<String, dynamic> && data.containsKey('list')) {
        // 兼容其他格式 (如 list 字段)
        posts = (data['list'] as List)
            .map((p) => _toPostEntity(p))
            .where((p) => p.id != '0' && p.id.isNotEmpty)
            .toList();
      } else if (data is List) {
        // 兼容直接返回数组
        posts = data
            .map((p) => _toPostEntity(p))
            .where((p) => p.id != '0' && p.id.isNotEmpty)
            .toList();
      }
      return Right(posts);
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

  @override
  Future<Either<Failure, List<TopicEntity>>> getTopics({
    int page = 1,
    int size = 20,
  }) async {
    try {
      final data = await remoteDataSource.getTopics(page: page, size: size);
      if (data is Map<String, dynamic> && data.containsKey('topics')) {
        return Right((data['topics'] as List)
            .map((t) => _toTopicEntity(t))
            .toList());
      }
      if (data is Map<String, dynamic> && data.containsKey('list')) {
        return Right((data['list'] as List)
            .map((t) => _toTopicEntity(t))
            .toList());
      }
      if (data is List) {
        return Right(data.map((t) => _toTopicEntity(t)).toList());
      }
      return const Right([]);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      if (e is Exception && e.toString().contains('暂未实现')) {
        return const Right([]);
      }
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, TopicEntity>> getTopicDetail(int topicId) async {
    try {
      final data = await remoteDataSource.getTopicDetail(topicId);
      if (data is Map<String, dynamic>) {
        return Right(_toTopicEntity(data));
      }
      return Left(UnknownFailure(message: 'Invalid topic data'));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TopicEntity>>> searchTopics({
    required String keyword,
    int page = 1,
    int size = 20,
  }) async {
    try {
      final data = await remoteDataSource.searchTopics(
        keyword: keyword,
        page: page,
        size: size,
      );
      if (data is Map<String, dynamic> && data.containsKey('topics')) {
        return Right((data['topics'] as List)
            .map((t) => _toTopicEntity(t))
            .toList());
      }
      if (data is Map<String, dynamic> && data.containsKey('list')) {
        return Right((data['list'] as List)
            .map((t) => _toTopicEntity(t))
            .toList());
      }
      if (data is List) {
        return Right(data.map((t) => _toTopicEntity(t)).toList());
      }
      return const Right([]);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      if (e is Exception && e.toString().contains('暂未实现')) {
        return const Right([]);
      }
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> followTopic(int topicId) async {
    try {
      await remoteDataSource.followTopic(topicId);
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
  Future<Either<Failure, bool>> unfollowTopic(int topicId) async {
    try {
      await remoteDataSource.unfollowTopic(topicId);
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
  Future<Either<Failure, List<PostEntity>>> getTopicPosts({
    required int topicId,
    int page = 1,
    int size = 20,
    String? sortBy,
  }) async {
    try {
      final data = await remoteDataSource.getTopicPosts(
        topicId: topicId,
        page: page,
        size: size,
        sortBy: sortBy,
      );
      List<PostEntity> posts = [];
      if (data is Map<String, dynamic> && data.containsKey('posts')) {
        posts = (data['posts'] as List)
            .map((p) => _toPostEntity(p))
            .where((p) => p.id != '0' && p.id.isNotEmpty)
            .toList();
      } else if (data is Map<String, dynamic> && data.containsKey('items')) {
        posts = (data['items'] as List)
            .map((p) => _toPostEntity(p))
            .where((p) => p.id != '0' && p.id.isNotEmpty)
            .toList();
      } else if (data is Map<String, dynamic> && data.containsKey('list')) {
        posts = (data['list'] as List)
            .map((p) => _toPostEntity(p))
            .where((p) => p.id != '0' && p.id.isNotEmpty)
            .toList();
      } else if (data is List) {
        posts = data
            .map((p) => _toPostEntity(p))
            .where((p) => p.id != '0' && p.id.isNotEmpty)
            .toList();
      }
      return Right(posts);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      if (e is Exception && e.toString().contains('暂未实现')) {
        return const Right([]);
      }
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  TopicEntity _toTopicEntity(dynamic data) {
    final json = data as Map<String, dynamic>;
    return TopicEntity(
      id: (json['id'] ?? '').toString(),
      name: json['name']?.toString() ?? '',
      postCount: (json['post_count'] as num?)?.toInt() ?? 
                 (json['posts_count'] as num?)?.toInt() ?? 0,
      isHot: json['is_hot'] as bool? ?? json['is_official'] as bool? ?? false,
      coverImage: json['cover_image']?.toString(),
      slug: json['slug']?.toString(),
      description: json['description']?.toString(),
      followersCount: (json['followers_count'] as num?)?.toInt() ?? 0,
      isOfficial: json['is_official'] as bool? ?? false,
      status: json['status']?.toString(),
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? ''),
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? ''),
    );
  }

  UserEntity _toUserEntity(dynamic data) {
    final json = data as Map<String, dynamic>;
    return UserEntity(
      id: (json['id'] ?? '').toString(),
      nickname: json['nickname']?.toString() ?? '',
      avatar: json['avatar']?.toString(),
      background: json['background']?.toString(),
      bio: json['bio']?.toString(),
      phone: json['phone']?.toString(),
      email: json['email']?.toString(),
      followersCount: (json['followers_count'] as num?)?.toInt() ?? 0,
      followingCount: (json['following_count'] as num?)?.toInt() ?? 0,
      postsCount: (json['posts_count'] as num?)?.toInt() ?? 0,
      isVerified: json['is_verified'] as bool? ?? false,
      isFollowing: json['is_followed'] as bool? ?? false,
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? ''),
    );
  }

  PostEntity _toPostEntity(dynamic data) {
    final json = data as Map<String, dynamic>;

    // 处理 author 字段：可能是对象，也可能是 author_id
    UserEntity author;
    if (json.containsKey('author') && json['author'] is Map<String, dynamic>) {
      author = _toUserEntity(json['author']);
    } else {
      // 如果只有 author_id，创建一个默认的 UserEntity
      author = UserEntity(
        id: (json['author_id'] ?? '').toString(),
        nickname: '',
        avatar: null,
        bio: null,
        followersCount: 0,
        followingCount: 0,
        postsCount: 0,
        isVerified: false,
        createdAt: DateTime.now(),
      );
    }

    return PostEntity(
      id: (json['id'] ?? '').toString(),
      content: json['content']?.toString() ?? '',
      author: author,
      images: (json['images'] as List?)
              ?.map((e) {
                if (e is String) return e;
                if (e is Map<String, dynamic>) return e['url']?.toString() ?? '';
                return '';
              })
              .where((url) => url.isNotEmpty)
              .toList() ??
          [],
      likesCount: (json['like_count'] as num?)?.toInt() ?? 0,
      commentsCount: (json['comment_count'] as num?)?.toInt() ?? 0,
      sharesCount: (json['share_count'] as num?)?.toInt() ?? 0,
      isLiked: json['is_liked'] as bool? ?? false,
      topics: (json['topics'] as List?)?.map((e) => e.toString()).toList() ?? [],
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ?? DateTime.now(),
    );
  }
}