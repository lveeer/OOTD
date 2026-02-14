import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/topic_entity.dart';
import '../entities/user_entity.dart';
import '../entities/post_entity.dart';

/// 发现页仓库接口
abstract class DiscoverRepository {
  /// 获取热门话题
  Future<Either<Failure, List<TopicEntity>>> getHotTopics({int limit = 10});

  /// 获取推荐用户
  Future<Either<Failure, List<UserEntity>>> getRecommendedUsers({
    int page = 1,
    int size = 20,
  });

  /// 获取趋势帖子
  Future<Either<Failure, List<PostEntity>>> getTrendingPosts({
    int page = 1,
    int size = 20,
  });

  /// 关注用户
  Future<Either<Failure, bool>> followUser(String userId);

  /// 取消关注用户
  Future<Either<Failure, bool>> unfollowUser(String userId);

  /// 获取话题列表
  Future<Either<Failure, List<TopicEntity>>> getTopics({
    int page = 1,
    int size = 20,
  });

  /// 获取话题详情
  Future<Either<Failure, TopicEntity>> getTopicDetail(int topicId);

  /// 搜索话题
  Future<Either<Failure, List<TopicEntity>>> searchTopics({
    required String keyword,
    int page = 1,
    int size = 20,
  });

  /// 关注话题
  Future<Either<Failure, bool>> followTopic(int topicId);

  /// 取消关注话题
  Future<Either<Failure, bool>> unfollowTopic(int topicId);

  /// 获取话题帖子列表
  Future<Either<Failure, List<PostEntity>>> getTopicPosts({
    required int topicId,
    int page = 1,
    int size = 20,
    String? sortBy,
  });
}