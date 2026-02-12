import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/post_models.dart';
import '../../../../shared/models/media_file.dart';
import '../../../../shared/models/user.dart';
import '../../../../shared/models/media_file.dart' show MediaType;
import '../datasources/feed_remote_data_source.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/feed_repository.dart';

/// Feed流仓库实现
@Injectable(as: FeedRepository)
class FeedRepositoryImpl implements FeedRepository {
  final FeedRemoteDataSource remoteDataSource;

  FeedRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<PostEntity>>> getFeed({
    int page = 1,
    int size = 20,
  }) async {
    try {
      final response = await remoteDataSource.getFeed(page: page, size: size);
      return Right(response.posts.map(_toEntity).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PostEntity>>> getRecommendFeed({
    int page = 1,
    int size = 20,
  }) async {
    try {
      final response =
          await remoteDataSource.getRecommendFeed(page: page, size: size);
      return Right(response.posts.map(_toEntity).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PostEntity>>> searchPosts({
    required String keyword,
    int page = 1,
    int size = 20,
    String? topic,
  }) async {
    try {
      final response = await remoteDataSource.searchPosts(
        keyword: keyword,
        page: page,
        size: size,
        topic: topic,
      );
      return Right(response.posts.map(_toEntity).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PostEntity>>> getCollections({
    int page = 1,
    int size = 20,
  }) async {
    try {
      final response =
          await remoteDataSource.getCollections(page: page, size: size);
      return Right(response.posts.map(_toEntity).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, PostEntity>> toggleLike(String postId) async {
    try {
      // 先获取帖子详情以检查当前点赞状态
      final post = await remoteDataSource.getPostDetail(int.parse(postId));

      if (post.is_liked) {
        await remoteDataSource.unlikePost(int.parse(postId));
      } else {
        await remoteDataSource.likePost(int.parse(postId));
      }

      // 获取更新后的帖子详情
      final updatedPost = await remoteDataSource.getPostDetail(int.parse(postId));
      return Right(_toEntity(updatedPost));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  PostEntity _toEntity(dynamic post) {
    if (post is Post) {
      return PostEntity(
        id: post.id.toString(),
        content: post.content,
        author: User(
          id: post.author_id.toString(),
          nickname: post.author?.nickname ?? '',
          avatar: post.author?.avatar,
          createdAt: DateTime.now(),
        ),
        images: post.images
            .map((url) => MediaFile(
                  id: url,
                  path: url,
                  url: url,
                  type: MediaType.image,
                  width: 0,
                  height: 0,
                  size: 0,
                ))
            .toList(),
        tags: const [],
        likesCount: post.like_count,
        commentsCount: post.comment_count,
        sharesCount: post.share_count,
        isLiked: post.is_liked,
        isCollected: post.is_collected,
        topics: post.topics,
        createdAt: DateTime.tryParse(post.created_at) ?? DateTime.now(),
        updatedAt: DateTime.tryParse(post.updated_at) ?? DateTime.now(),
      );
    }
    // 处理 Map 类型
    final json = post as Map<String, dynamic>;
    return PostEntity(
      id: (json['id'] ?? '').toString(),
      content: json['content']?.toString() ?? '',
      author: User(
        id: (json['author_id'] ?? '').toString(),
        nickname: json['author']?['nickname'] ?? '',
        avatar: json['author']?['avatar'],
        createdAt: DateTime.now(),
      ),
      images: (json['images'] as List? ?? [])
          .map((url) => MediaFile(
                id: url.toString(),
                path: url.toString(),
                url: url.toString(),
                type: MediaType.image,
                width: 0,
                height: 0,
                size: 0,
              ))
          .toList(),
      tags: const [],
      likesCount: json['like_count'] as int? ?? 0,
      commentsCount: json['comment_count'] as int? ?? 0,
      sharesCount: json['share_count'] as int? ?? 0,
      isLiked: json['is_liked'] as bool? ?? false,
      isCollected: json['is_collected'] as bool? ?? false,
      topics: (json['topics'] as List?)?.map((e) => e.toString()).toList() ?? [],
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? '') ?? DateTime.now(),
    );
  }
}