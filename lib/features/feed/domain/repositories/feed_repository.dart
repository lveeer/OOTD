import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/post_models.dart';
import '../entities/post_entity.dart';

/// Feed流仓库接口
abstract class FeedRepository {
  /// 获取关注流
  Future<Either<Failure, List<PostEntity>>> getFeed({
    int page = 1,
    int size = 20,
  });

  /// 获取推荐流
  Future<Either<Failure, List<PostEntity>>> getRecommendFeed({
    int page = 1,
    int size = 20,
  });

  /// 搜索帖子
  Future<Either<Failure, List<PostEntity>>> searchPosts({
    required String keyword,
    int page = 1,
    int size = 20,
    String? topic,
  });

  /// 获取收藏列表
  Future<Either<Failure, List<PostEntity>>> getCollections({
    int page = 1,
    int size = 20,
  });

  /// 切换点赞状态
  Future<Either<Failure, PostEntity>> toggleLike(String postId);
}