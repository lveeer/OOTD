import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/comment_models.dart';
import '../../../../core/models/post_models.dart';
import '../../../../core/models/user_models.dart';
import '../../../../shared/models/media_file.dart';
import '../../../feed/domain/entities/post_entity.dart';
import '../datasources/post_remote_data_source.dart';
import '../../domain/repositories/post_detail_repository.dart';

/// 帖子详情页仓库实现
@Injectable(as: PostDetailRepository)
class PostDetailRepositoryImpl implements PostDetailRepository {
  final PostRemoteDataSource remoteDataSource;

  PostDetailRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, PostEntity>> getPostDetail(String postId) async {
    try {
      final post = await remoteDataSource.getPostDetail(int.parse(postId));
      return Right(_toEntity(post));
    } on ServerException {
      return Left(const ServerFailure(message: '服务器错误'));
    }
  }

  @override
  Future<Either<Failure, PostEntity>> likePost(String postId) async {
    try {
      await remoteDataSource.likePost(int.parse(postId));
      final post = await remoteDataSource.getPostDetail(int.parse(postId));
      return Right(_toEntity(post));
    } on ServerException {
      return Left(const ServerFailure(message: '服务器错误'));
    }
  }

  @override
  Future<Either<Failure, PostEntity>> unlikePost(String postId) async {
    try {
      await remoteDataSource.unlikePost(int.parse(postId));
      final post = await remoteDataSource.getPostDetail(int.parse(postId));
      return Right(_toEntity(post));
    } on ServerException {
      return Left(const ServerFailure(message: '服务器错误'));
    }
  }

  @override
  Future<Either<Failure, PostEntity>> collectPost(String postId) async {
    try {
      await remoteDataSource.collectPost(postId: int.parse(postId));
      final post = await remoteDataSource.getPostDetail(int.parse(postId));
      return Right(_toEntity(post));
    } on ServerException {
      return Left(const ServerFailure(message: '服务器错误'));
    }
  }

  @override
  Future<Either<Failure, PostEntity>> uncollectPost(String postId) async {
    try {
      await remoteDataSource.uncollectPost(int.parse(postId));
      final post = await remoteDataSource.getPostDetail(int.parse(postId));
      return Right(_toEntity(post));
    } on ServerException {
      return Left(const ServerFailure(message: '服务器错误'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> sharePost(String postId) async {
    try {
      final response = await remoteDataSource.sharePost(
        postId: int.parse(postId),
        platform: 'wechat',
      );
      return Right({
        'share_count': response.share_count,
        'share_url': response.share_url,
      });
    } on ServerException {
      return Left(const ServerFailure(message: '服务器错误'));
    }
  }

  @override
  Future<Either<Failure, void>> followUser(String userId) async {
    try {
      await remoteDataSource.followUser(int.parse(userId));
      return const Right(null);
    } on ServerException {
      return Left(const ServerFailure(message: '服务器错误'));
    }
  }

  @override
  Future<Either<Failure, void>> unfollowUser(String userId) async {
    try {
      await remoteDataSource.unfollowUser(int.parse(userId));
      return const Right(null);
    } on ServerException {
      return Left(const ServerFailure(message: '服务器错误'));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getComments(
    String postId, {
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final response = await remoteDataSource.getComments(
        postId: int.parse(postId),
        page: page,
        size: pageSize,
      );
      return Right(response.comments.map((comment) => _commentToMap(comment)).toList());
    } on ServerException {
      return Left(const ServerFailure(message: '服务器错误'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> createComment(
    String postId,
    String content, {
    String? replyToUserId,
  }) async {
    try {
      final comment = await remoteDataSource.addComment(
        postId: int.parse(postId),
        content: content,
        parentId: replyToUserId != null ? int.parse(replyToUserId) : null,
      );
      return Right(_commentToMap(comment));
    } on ServerException {
      return Left(const ServerFailure(message: '服务器错误'));
    }
  }

  PostEntity _toEntity(Post model) {
    return PostEntity(
      id: model.id.toString(),
      content: model.content,
      author: _userToEntity(model.author),
      images: model.images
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
      tags: [],
      likesCount: model.like_count,
      commentsCount: model.comment_count,
      sharesCount: model.share_count,
      isLiked: model.is_liked,
      isCollected: model.is_collected,
      topics: model.topics,
      createdAt: DateTime.tryParse(model.created_at) ?? DateTime.now(),
      updatedAt: DateTime.tryParse(model.updated_at),
    );
  }

  Map<String, dynamic> _commentToMap(Comment comment) {
    return {
      'id': comment.id.toString(),
      'postId': comment.post_id.toString(),
      'userId': comment.user_id.toString(),
      'user': {
        'id': comment.user?.id.toString(),
        'nickname': comment.user?.nickname,
        'avatar': comment.user?.avatar,
      },
      'parentId': comment.parent_id?.toString(),
      'content': comment.content,
      'likesCount': comment.like_count,
      'isLiked': comment.is_liked,
      'createdAt': DateTime.tryParse(comment.created_at) ?? DateTime.now(),
    };
  }

  dynamic _userToEntity(PostAuthor? author) {
    if (author == null) return null;
    return {
      'id': author.id.toString(),
      'nickname': author.nickname,
      'avatar': author.avatar,
      'isVerified': author.is_verified,
    };
  }
}
