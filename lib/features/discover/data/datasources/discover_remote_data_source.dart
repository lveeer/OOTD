import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/mock/mock_config.dart';
import '../../../../core/mock/mock_data.dart';

/// 发现页远程数据源
/// 注意：部分功能暂未实现后端接口，使用 Mock 数据
@injectable
class DiscoverRemoteDataSource {
  final ApiService _apiService;

  DiscoverRemoteDataSource(this._apiService);

  /// 获取热门话题
  /// 注意：后端暂未实现此接口，使用 Mock 数据
  Future<dynamic> getHotTopics({int limit = 10}) async {
    if (MockConfig.enabled) {
      return {'code': 0, 'message': 'success', 'data': mockTopicList.take(limit).toList()};
    }
    // TODO: 等待后端实现 /api/v1/topics/hot 接口
    throw Exception('热门话题接口暂未实现');
  }

  /// 获取推荐用户
  /// 注意：后端暂未实现此接口，使用 Mock 数据
  Future<dynamic> getRecommendedUsers({
    int page = 1,
    int size = 20,
  }) async {
    if (MockConfig.enabled) {
      return {'code': 0, 'message': 'success', 'data': mockUserList.take(size).toList()};
    }
    // TODO: 等待后端实现 /api/v1/users/recommended 接口
    throw Exception('推荐用户接口暂未实现');
  }

  /// 获取趋势帖子
  /// 使用推荐流接口替代
  Future<dynamic> getTrendingPosts({
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.recommendFeed,
      queryParameters: {'page': page, 'size': size},
      parser: (data) => data,
    );
  }

  /// 关注用户
  Future<void> followUser(String userId) async {
    await _apiService.post(
      ApiEndpoints.followUser(int.parse(userId)),
      parser: (data) => data,
    );
  }

  /// 取消关注用户
  Future<void> unfollowUser(String userId) async {
    await _apiService.delete(
      ApiEndpoints.unfollowUser(int.parse(userId)),
      parser: (data) => data,
    );
  }
}