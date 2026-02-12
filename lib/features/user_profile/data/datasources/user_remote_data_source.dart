import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/user_models.dart';
import '../../../../core/network/api_service.dart';

/// 用户远程数据源
@injectable
class UserRemoteDataSource {
  final ApiService _apiService;

  UserRemoteDataSource(this._apiService);

  /// 获取用户资料
  Future<User> getUserProfile(int userId) async {
    return await _apiService.get(
      ApiEndpoints.user(userId),
      parser: (data) {
        return User.fromJson(data);
      },
    );
  }

  /// 更新用户资料
  Future<void> updateUserProfile({
    required int userId,
    String? nickname,
    String? avatar,
    String? background,
    String? bio,
  }) async {
    await _apiService.putNoData(
      ApiEndpoints.updateUser(userId),
      data: UpdateProfileRequest(
        nickname: nickname,
        avatar: avatar,
        background: background,
        bio: bio,
      ).toJson(),
    );
  }

  /// 关注用户
  Future<void> followUser(int userId) async {
    await _apiService.postNoData(
      ApiEndpoints.followUser(userId),
    );
  }

  /// 取消关注用户
  Future<void> unfollowUser(int userId) async {
    await _apiService.deleteNoData(
      ApiEndpoints.unfollowUser(userId),
    );
  }

  /// 获取粉丝列表
  Future<PaginatedData<FollowerUser>> getFollowers({
    required int userId,
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.getFollowers(userId),
      queryParameters: {
        'page': page,
        'size': size,
      },
      parser: (data) {
        return PaginatedData.fromJson(
          data,
          (json) => FollowerUser.fromJson(json as Map<String, dynamic>),
        );
      },
    );
  }

  /// 获取关注列表
  Future<PaginatedData<FollowerUser>> getFollowing({
    required int userId,
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.getFollowing(userId),
      queryParameters: {
        'page': page,
        'size': size,
      },
      parser: (data) {
        return PaginatedData.fromJson(
          data,
          (json) => FollowerUser.fromJson(json as Map<String, dynamic>),
        );
      },
    );
  }

  /// 获取用户帖子列表
  Future<PostPaginatedResponse> getUserPosts({
    required int userId,
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.getUserPosts(userId),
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

  /// 获取用户喜欢的帖子列表
  Future<PostPaginatedResponse> getUserLikes({
    required int userId,
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.getUserLikes(userId),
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

  /// 获取用户收藏的帖子列表
  Future<PostPaginatedResponse> getUserCollections({
    required int userId,
    int page = 1,
    int size = 20,
  }) async {
    return await _apiService.get(
      ApiEndpoints.getUserCollections(userId),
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
}
