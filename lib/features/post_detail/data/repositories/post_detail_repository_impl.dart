import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/comment_models.dart';
import '../../../../core/models/post_models.dart';
import '../../../../core/models/user_models.dart' as core_models;
import '../../../../shared/models/media_file.dart';
import '../../../../shared/models/product.dart';
import '../../../../shared/models/tag.dart';
import '../../../../shared/models/user.dart';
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
      // 过滤掉无效评论（id 为 0 且 content 为空的评论）
      final validComments = response.comments
          .where((comment) => comment.id != 0 || comment.content.isNotEmpty)
          .map((comment) => _commentToMap(comment))
          .toList();
      return Right(validComments);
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
      tags: model.tags?.map((tag) => _postTagToTag(tag)).toList() ?? [],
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

  Tag _postTagToTag(PostTag postTag) {
    return Tag(
      id: postTag.id.toString(),
      imageIndex: postTag.image_index,
      relativePosition: Offset(postTag.x, postTag.y),
      product: _simpleProductToProduct(postTag.product),
      createdAt: DateTime.tryParse(postTag.created_at) ?? DateTime.now(),
    );
  }

  Product _simpleProductToProduct(SimpleProduct? simpleProduct) {
    if (simpleProduct == null) {
      return Product(
        id: '',
        title: '未知商品',
        imageUrl: '',
        originalPrice: 0,
        finalPrice: 0,
      );
    }
    return Product(
      id: simpleProduct.id,
      title: simpleProduct.title,
      imageUrl: simpleProduct.image_url,
      originalPrice: simpleProduct.price,
      finalPrice: simpleProduct.price,
      commission: simpleProduct.commission,
      productUrl: simpleProduct.click_url,
    );
  }

  Map<String, dynamic> _commentToMap(Comment comment) {
    // 跳过无效评论（id 为 0 且 content 为空）
    if (comment.id == 0 && comment.content.isEmpty) {
      return {
        'id': '0',
        'postId': '0',
        'userId': '0',
        'author': {
          'id': 0,
          'nickname': '匿名用户',
          'avatar': '',
        },
        'parentId': null,
        'content': '',
        'likesCount': 0,
        'isLiked': false,
        'createdAt': DateTime.now(),
        'replies': [],
      };
    }

    return {
      'id': comment.id.toString(),
      'postId': comment.post_id.toString(),
      'userId': comment.user_id.toString(),
      'author': {
        'id': comment.user?.id ?? 0,
        'nickname': comment.user?.nickname ?? '匿名用户',
        'avatar': comment.user?.avatar ?? '',
      },
      'parentId': comment.parent_id?.toString(),
      'content': comment.content,
      'likesCount': comment.like_count,
      'isLiked': comment.is_liked,
      'createdAt': DateTime.tryParse(comment.created_at) ?? DateTime.now(),
      'replies': comment.replies?.map((reply) => _commentToMap(reply)).toList() ?? [],
    };
  }

  User _userToEntity(core_models.PostAuthor? author) {
    if (author == null) {
      return User(
        id: '0',
        nickname: '未知用户',
        createdAt: DateTime.now(),
      );
    }
    return User(
      id: author.id.toString(),
      nickname: author.nickname ?? '未知用户',
      avatar: author.avatar,
      isVerified: author.is_verified,
      isFollowing: author.is_followed,
      createdAt: DateTime.now(),
    );
  }
}
