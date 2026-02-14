import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/api_service.dart';

/// 发现页远程数据源
@injectable
class DiscoverRemoteDataSource {
  final ApiService _apiService;

  DiscoverRemoteDataSource(this._apiService);

  /// 获取热门话题
  Future<dynamic> getHotTopics({int limit = 10}) async {
    return await _apiService.get(
      ApiEndpoints.hotTopics,
      queryParameters: {'limit': limit},
      parser: (data) => data,
    );
  }

  /// 获取推荐用户
  Future<dynamic> getRecommendedUsers({
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.recommendedUsers,
      queryParameters: {'page': page, 'size': size},
      parser: (data) => data,
    );
  }

  /// 获取趋势帖子
  Future<dynamic> getTrendingPosts({
    int page = 1,
    int size = 20,
    String period = '24h',
  }) async {
    return await _apiService.get(
      ApiEndpoints.trendingFeed,
      queryParameters: {'page': page, 'size': size, 'period': period},
      parser: (data) => data,
    );
  }

  /// 关注用户
  Future<void> followUser(String userId) async {
    await _apiService.postNoData(
      ApiEndpoints.followUser(int.parse(userId)),
    );
  }
  
  /// 取消关注用户
  Future<void> unfollowUser(String userId) async {
    await _apiService.deleteNoData(
      ApiEndpoints.unfollowUser(int.parse(userId)),
    );
  }  /// 获取话题列表
  Future<dynamic> getTopics({
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.topics,
      queryParameters: {'page': page, 'size': size},
      parser: (data) => data,
    );
  }

  /// 获取话题详情
  Future<dynamic> getTopicDetail(int topicId) async {
    return await _apiService.get(
      ApiEndpoints.topic(topicId),
      parser: (data) => data,
    );
  }

  /// 搜索话题
  Future<dynamic> searchTopics({
    required String keyword,
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.searchTopics,
      queryParameters: {
        'keyword': keyword,
        'page': page,
        'size': size,
      },
      parser: (data) => data,
    );
  }

  /// 关注话题

  Future<void> followTopic(int topicId) async {

    await _apiService.postNoData(

      ApiEndpoints.followTopic(topicId),

    );

  }

  

  /// 取消关注话题

  Future<void> unfollowTopic(int topicId) async {

    await _apiService.deleteNoData(

      ApiEndpoints.unfollowTopic(topicId),

    );

  }

  /// 获取话题帖子列表
  Future<dynamic> getTopicPosts({
    required int topicId,
    int page = 1,
    int size = 20,
    String? sortBy,
  }) async {
    return await _apiService.get(
      ApiEndpoints.topicPosts(topicId),
      queryParameters: {
        'page': page,
        'size': size,
        if (sortBy != null) 'sort_by': sortBy,
      },
      parser: (data) => data,
    );
  }
}