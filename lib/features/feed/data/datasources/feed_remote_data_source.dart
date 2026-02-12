import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/post_models.dart';
import '../../../../core/network/api_service.dart';

/// Feed流远程数据源
@injectable
class FeedRemoteDataSource {
  final ApiService _apiService;

  FeedRemoteDataSource(this._apiService);

  /// 获取关注流
  Future<PostPaginatedResponse> getFeed({
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.feed,
      queryParameters: {
        'page': page,
        'size': size,
      },
      parser: (data) {
        return PostPaginatedResponse.fromJson(
          data,
          (json) => json as Map<String, dynamic>,
        );
      },
    );
  }

  /// 获取推荐流
  Future<PostPaginatedResponse> getRecommendFeed({
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.recommendFeed,
      queryParameters: {
        'page': page,
        'size': size,
      },
      parser: (data) {
        return PostPaginatedResponse.fromJson(
          data,
          (json) => json as Map<String, dynamic>,
        );
      },
    );
  }

  /// 搜索帖子
  Future<PostPaginatedResponse> searchPosts({
    required String keyword,
    int page = 1,
    int size = 20,
    String? topic,
  }) async {
    final queryParameters = <String, dynamic>{
      'keyword': keyword,
      'page': page,
      'size': size,
    };
    if (topic != null) {
      queryParameters['topic'] = topic;
    }

    return await _apiService.get(
      ApiEndpoints.posts + '/search',
      queryParameters: queryParameters,
      parser: (data) {
        return PostPaginatedResponse.fromJson(
          data,
          (json) => json as Map<String, dynamic>,
        );
      },
    );
  }

  /// 获取收藏列表
  Future<PostPaginatedResponse> getCollections({
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.collections,
      queryParameters: {
        'page': page,
        'size': size,
      },
      parser: (data) {
        return PostPaginatedResponse.fromJson(
          data,
          (json) => json as Map<String, dynamic>,
        );
      },
    );
  }

  /// 点赞帖子
  Future<void> likePost(int postId) async {
    await _apiService.post(
      ApiEndpoints.likePost(postId),
      parser: (data) => null,
    );
  }

  /// 取消点赞帖子
  Future<void> unlikePost(int postId) async {
    await _apiService.delete(
      ApiEndpoints.unlikePost(postId),
      parser: (data) => null,
    );
  }

  /// 获取帖子详情
  Future<Post> getPostDetail(int postId) async {
    return await _apiService.get(
      ApiEndpoints.post(postId),
      parser: (data) {
        return Post.fromJson(data);
      },
    );
  }
}